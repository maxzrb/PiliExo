"""用固定上游快照验证查新、审查、回填和发布边界。"""

import io
import json
from contextlib import redirect_stdout
from pathlib import Path
import tempfile
import unittest
from unittest.mock import patch

import upstream_sync as sync


INPUT = json.loads(sync.read(sync.ROOT / "test/fixtures/upstream_sync.json"))
REF = json.loads(sync.read(sync.ROOT / "test/ref/fate/upstream-sync"))


def snapshot(key, records):
    base = INPUT[key]["base"]
    commits = []
    for sha, stamp, title in records:
        parents = [commits[-1]["sha"] if commits else base]
        if title == "合并历史":
            parents.append(base)
        commits.append({"sha": sha, "parents": [{"sha": x} for x in parents],
                        "commit": {"committer": {"date": stamp}, "message": title}})
    return {"base_commit": {"sha": base}, "merge_base_commit": {"sha": base},
            "commits": commits, "total_commits": len(records),
            "ahead_by": len(records), "behind_by": 0}


class UpstreamTest(unittest.TestCase):
    def setUp(self):
        tmp = sync.ROOT / "tmp"
        tmp.mkdir(exist_ok=True)
        work = tempfile.TemporaryDirectory(dir=tmp)
        self.addCleanup(work.cleanup)
        self.root = Path(work.name)
        docs = self.root / "docs"
        (docs / "codex").mkdir(parents=True)
        (docs / "codex/STATUS.md").write_text(
            "## 上游同步持久化排除清单\n| `828de30e9e` | 旧映射 |\n", encoding="utf-8")
        self.data = {k: snapshot(k, INPUT[k]["commits"]) for k in sync.REPOS}
        self.ranges = {k: (INPUT[k]["base"], INPUT[k]["commits"][-1][0]) for k in sync.REPOS}
        self.report = docs / "上游同步审查-2026-12-29.md"
        self.ledger = docs / "上游同步台账.md"
        self.ledger.write_text("\n".join(
            f"| {sync.NAMES[k]} | `{head}` | `{base}` |"
            for k, (base, head) in self.ranges.items()), encoding="utf-8")
        with patch.object(sync, "ROOT", self.root):
            self.draft = sync.draft(self.ranges, self.data, [], "样例")
        review = self.draft
        for result in ["暂缓", "工作区（部分）", "随 P02", "候选"]:
            review = review.replace("待审 | 待审 | 待核对", f"建议 | {result} | 已核对差异", 1)
        self.review = review
        self.report.write_text(review, encoding="utf-8")

    def test_scan_is_read_only_and_follows_pages(self):
        origin = INPUT["origin"]
        ref = "refs/tags/" + origin["tag"]

        def github(repo, url):
            if url == "releases/latest":
                return {"tag_name": origin["tag"]}
            key = next(k for k, name in sync.REPOS.items() if name == repo)
            base, head = self.ranges[key]
            if url == "commits/HEAD":
                return {"sha": head}
            self.assertIn(f"{base}...{head}?", url)
            page = int(url.split("=")[-1])
            data = self.data[key]
            return {**data, "commits": data["commits"][page-1:page]}

        remote = (f"{origin['main']}\trefs/heads/main\n{origin['tagObject']}\t{ref}\n"
                  f"{origin['source']}\t{ref}^{{}}\n")
        ledger = self.ledger.read_bytes()
        with (patch.object(sync, "ROOT", self.root), patch.object(sync, "github", github),
              patch.object(sync.subprocess, "check_output", side_effect=[remote, " M lib/a", origin["main"]]),
              redirect_stdout(io.StringIO())):
            sync.scan({k: (base, base) for k, (base, _) in self.ranges.items()}, [])
        self.assertEqual(ledger, self.ledger.read_bytes())
        folder, = (self.root / "tmp").iterdir()
        draft = sync.read(folder / "review.md")
        for k in ["base", "archived", "same", "merge"]:
            self.assertIn(REF[k], draft)
        with self.assertRaisesRegex(ValueError, "尚未完成"):
            sync.parse_round(draft)
        ranges, rows = sync.parse_round(self.review)
        sync.verify(folder, ranges, rows)
        self.assertEqual(list(rows), REF["order"])
        self.assertEqual(rows["P01"][1], REF["day"])
        out = io.StringIO()
        with redirect_stdout(out):
            sync.summary(*sync.history(self.root), pending=True)
        self.assertEqual([s.split()[0] for s in out.getvalue().splitlines()
                          if s.startswith("  ")], REF["pending"])

    def test_no_new_commits(self):
        ranges = {k: (base, base) for k, (base, _) in self.ranges.items()}
        data = {k: snapshot(k, []) for k in sync.REPOS}
        self.assertEqual(sync.parse_round(sync.draft(ranges, data, [], "")), (ranges, {}))

    def test_wrong_range_missing_page_and_duplicates(self):
        base, head = self.ranges["P"]
        data = self.data["P"]
        for change in [{"behind_by": 1}, {"total_commits": 3},
                       {"commits": [data["commits"][1]] * 2},
                       {"merge_base_commit": {"sha": head}}]:
            with self.subTest(change=change), self.assertRaises(ValueError):
                sync.members({**data, **change}, base, head)
        with (patch.object(sync, "github", return_value={**data, "commits": []}),
              self.assertRaisesRegex(ValueError, "分页")):
            sync.compare(sync.REPOS["P"], base, head)

    def test_invalid_progress_and_linked_items(self):
        for old, new in [("P01 |", "P02 |"), ("随 P02", "随 P90"), ("随 P02", "随 N01"),
                         ("工作区（部分）", "已发布"), ("暂缓", "已提交")]:
            with self.subTest(new=new), self.assertRaises(ValueError):
                sync.parse_round(self.review.replace(old, new, 1))

    def test_second_round_same_day_only_one_source_advanced(self):
        ledger = sync.read(self.ledger)
        bases = {k: head for k, (_, head) in self.ranges.items()}
        head = "6" * 40
        ranges = {"P": (bases["P"], head), "N": (bases["N"], bases["N"])}
        data = {"P": snapshot("P", [[head, "2026-12-30T03:00:00Z", "新修改"]]),
                "N": snapshot("N", [])}
        for key, part in data.items():
            part["base_commit"] = part["merge_base_commit"] = {"sha": bases[key]}
            (self.root / f"{key.lower()}.json").write_text(json.dumps(part), encoding="utf-8")
        _, old = sync.history(self.root)
        review = sync.draft(ranges, data, old, "样例")
        review = review.replace("待审 | 待审 | 待核对", "建议 | 候选 | 需确认调用路径")
        self.report.with_name("上游同步审查-2026-12-29-02.md").write_text(review, encoding="utf-8")
        self.ledger.write_text(ledger.replace(bases["P"], head), encoding="utf-8")
        cursors, rounds = sync.history(self.root)
        self.assertEqual(cursors["P"], (head, INPUT["P"]["base"]))
        self.assertEqual(cursors["N"], (bases["N"], INPUT["N"]["base"]))
        self.assertEqual([len(r[2]) for r in rounds], [4, 1])
        sync.verify(self.root, *rounds[-1][1:])

    def test_snapshot_rejects_changed_order_or_date_even_when_counts_match(self):
        ranges, rows = sync.parse_round(self.review)
        for key, data in self.data.items():
            (self.root / f"{key.lower()}.json").write_text(json.dumps(data), encoding="utf-8")
        bad_order = dict(rows)
        bad_order["P01"], bad_order["P02"] = rows["P02"], rows["P01"]
        bad_date = {**rows, "P01": (rows["P01"][0], "01-01", *rows["P01"][2:])}
        for changed in [bad_order, bad_date]:
            with self.assertRaisesRegex(ValueError, "与快照不符"):
                sync.verify(self.root, ranges, changed)

    def test_cursors_cannot_skip_a_round_or_promote_unreleased_work(self):
        ledger = sync.read(self.ledger)
        base, head = self.ranges["P"]
        for old, new in [(head, base), (base, head)]:
            self.ledger.write_text(ledger.replace(old, new), encoding="utf-8")
            with self.assertRaises(ValueError):
                sync.history(self.root)
        self.ledger.write_text(ledger, encoding="utf-8")
        self.report.with_name("上游同步审查-2026-12-30.md").write_text(self.review, encoding="utf-8")
        with self.assertRaisesRegex(ValueError, "跨轮"):
            sync.history(self.root)
