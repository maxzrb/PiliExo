"""核对 PiliExo 上游台账，并在 tmp 下生成双上游增量审查草稿。"""

import argparse
import html
import json
import re
import subprocess
import sys
import tempfile
from collections import Counter
from datetime import datetime, timedelta, timezone
from pathlib import Path
from urllib.request import Request, urlopen

ROOT = Path(__file__).resolve().parents[1]
REPOS = {"P": "bggRGjQaUbCoE/PiliPlus", "N": "Starfallan/PiliNara"}
NAMES = {k: repo.split("/")[1] for k, repo in REPOS.items()}
CST = timezone(timedelta(hours=8))
SHA = r"[0-9a-f]{40}"
CHOICES = "优先 建议 可选 暂缓 配套 已覆盖 重复 排除".split()
STATE = re.compile(
    r"待实施|候选|暂缓|已覆盖|重复|排除|随 [PN]\d+|"
    r"工作区(?:（部分）)?|已提交(?:（部分）)? [0-9a-f]{9,40}|"
    r"已发布(?:（部分）)? [0-9a-f]{9,40} v[\w.-]+"
)
HEADER = ("| 编号 | 月日 | 上游提交 | 改动 | 初审 | 处理结果 | 核对依据和建议 |\n"
          "|---|---|---|---|---|---|---|")


def require(ok, message):
    if not ok:
        raise ValueError(message)


def read(path):
    return path.read_text(encoding="utf-8-sig")


def parse_round(text):
    """从报告自身提取完整区间和逐笔结果，避免另维护一份状态文件。"""
    ranges, rows = {}, {}
    for key, repo in REPOS.items():
        name = NAMES[key]
        prefix = re.escape(f"| [{name} 对比](https://github.com/{repo}/compare/")
        matches = re.findall(prefix + rf"({SHA})\.\.\.({SHA})\) \| [^|]+ \| (\d+)", text)
        require(len(matches) == 1, f"{name} 缺少唯一的完整比较区间")
        base, head, count = matches[0]
        ranges[key] = base, head
        title = f"## {name} 逐笔表\n"
        require(text.count(title) == 1, f"{name} 逐笔表缺失或重复")
        table = text.split(title)[1].split("\n## ")[0]
        require(table.count(HEADER) == 1, f"{name} 表头与模板不符")
        seen = set()
        last = base
        for line in table.split(HEADER)[1].splitlines():
            if not line.startswith("|"):
                continue
            fields = line.removeprefix("| ").removesuffix(" |").split(" | ")
            require(len(fields) == 7 and all(x.strip() for x in fields), f"逐笔表缺列或空列 {line[:32]}")
            code, date, link, topic, choice, result, note = fields
            require(code == f"{key}{len(seen)+1:02d}", f"{code} 编号缺失、重复或错序")
            match = re.fullmatch(r"\[`([a-f0-9]{9})`\]\(https://github\.com/"
                                 + re.escape(repo) + rf"/commit/({SHA})\)", link)
            require(match and match[2].startswith(match[1]), f"{code} 提交链接与仓库或短 SHA 不符")
            sha = match[2]
            require(sha not in seen and sha != base, f"{code} 重复提交或包含起点")
            seen.add(sha)
            last = sha
            require(choice.strip("*") in CHOICES and STATE.fullmatch(result)
                    and not note.startswith("待核对") and re.fullmatch(r"\d\d-\d\d", date), f"{code} 尚未完成审查或缺少落地依据")
            rows[code] = (sha, date, topic, result)
        require(len(seen) == int(count), f"{name} 笔数与区间不符")
        require(last == head, f"{name} 区间终点不符")
    for code, (_, _, _, state) in rows.items():
        if state.startswith("随 "):
            target = state.split()[1]
            require(target in rows and not rows[target][3].startswith("随 "),
                    f"{code} 必须指向本轮独立主项")
    return ranges, rows


def history(root):
    docs = root / "docs"
    ledger = read(docs / "上游同步台账.md")
    cursors = {}
    for key, name in NAMES.items():
        matches = re.findall(rf"^\| {name} \| `({SHA})`[^|]*\| `({SHA})`", ledger, re.M)
        require(len(matches) == 1, f"台账缺少唯一的 {name} 双边界")
        cursors[key] = matches[0]

    # 12 月 24 日及之前的报告格式不同，保留作旧提交映射和决策证据。
    rounds, seen = [], set()
    for path in sorted(docs.glob("上游同步审查-*.md"), key=lambda p: p.stem):
        if path.stem < "上游同步审查-2026-12-29":
            continue
        try:
            ranges, rows = parse_round(read(path))
            if rounds:
                for key, (base, _) in ranges.items():
                    require(rounds[-1][1][key][1] == base, f"{NAMES[key]} 跨轮区间断开")
            for code, (sha, *_) in rows.items():
                ident = (code[0], sha)
                require(ident not in seen, f"{code} 同一上游的提交已在往轮出现")
                seen.add(ident)
        except ValueError as exc:
            raise ValueError(f"{path.name} · {exc}") from exc
        rounds.append((path, ranges, rows))
    require(rounds and rounds[0][0].name == "上游同步审查-2026-12-29.md", "缺少首轮逐笔记录")
    for key, (reviewed, released) in cursors.items():
        require(rounds[-1][1][key][1] == reviewed, f"{NAMES[key]} 最新已核对提交与报告不符")
        ends = [rounds[0][1][key][0]] + [r[1][key][1] for r in rounds]
        require(released in ends, f"{NAMES[key]} 已确认适配边界缺少对应轮次")
        for path, _, rows in rounds[:ends.index(released)]:
            for code, (_, _, _, state) in rows.items():
                if code.startswith(key) and state.startswith(("工作区", "已提交", "待实施")):
                    raise ValueError(f"{path.stem} {code} 尚未发布，不可推进适配边界")
    return cursors, rounds


def summary(cursors, rounds, pending):
    for key, (reviewed, released) in cursors.items():
        print(f"{NAMES[key]}  已审查 {reviewed[:12]}  已确认适配 {released[:12]}")
    for path, _, rows in rounds:
        counts = Counter(row[3].split()[0] for row in rows.values())
        print(f"{path.stem}  {len(rows)} 笔  " +
              "  ".join(f"{k} {n}" for k, n in counts.items()))
        if pending:
            for code, (sha, _, topic, state) in rows.items():
                if state in ("已覆盖", "排除", "重复") or state.startswith(("随 ", "已发布 ")):
                    continue
                print(f"  {code}  {sha[:9]}  {state}  {topic}")


def github(repo, endpoint):
    req = Request(f"https://api.github.com/repos/{repo}/{endpoint}",
                  headers={"User-Agent": "PiliExo-upstream-review"})
    with urlopen(req, timeout=30) as response:
        return json.load(response)


def compare(repo, base, head):
    """先锁定终点，再按页取完整成员。文件列表只用于参考。"""
    page = 1
    commits = []
    while True:
        data = github(repo, f"compare/{base}...{head}?per_page=100&page={page}")
        if page == 1:
            result = data.copy()
        require(data["total_commits"] == result["total_commits"] and
                data["base_commit"]["sha"] == base and data["behind_by"] == 0,
                f"{repo} 历史分叉或分页结果不一致，需复核共同祖先")
        commits.extend(data["commits"])
        if len(commits) >= result["total_commits"]:
            break
        require(data["commits"], f"{repo} 比较清单分页不完整")
        page += 1
    result["commits"] = commits
    members(result, base, head)
    return result


def members(data, base, head):
    require(data["base_commit"]["sha"] == data["merge_base_commit"]["sha"] == base
            and data["behind_by"] == 0, "比较起点变化或历史分叉")
    commits = data["commits"]
    shas = {item["sha"] for item in commits}
    require(len(shas) == len(commits) == data["total_commits"] == data["ahead_by"]
            and all(re.fullmatch(SHA, sha) for sha in shas)
            and base not in shas and (commits[-1]["sha"] == head if commits else head == base),
            "比较清单含重复、缺页或终点不符")
    return commits


def day(item):
    stamp = item["commit"]["committer"]["date"]
    return datetime.fromisoformat(stamp.replace("Z", "+00:00")).astimezone(CST).strftime("%m-%d")


def verify(folder, ranges, rows):
    for key, (base, head) in ranges.items():
        data = json.loads(read(folder / f"{key.lower()}.json"))
        expected = [(item["sha"], day(item)) for item in members(data, base, head)]
        actual = [row[:2] for code, row in rows.items() if code.startswith(key)]
        require(actual == expected, f"{NAMES[key]} 逐笔 SHA、日期或顺序与快照不符")


def old_refs(docs):
    """短 SHA 只作查找线索，避免把相同前缀或本地提交误判为已移植。"""
    refs = {}
    files = [*sorted(docs.glob("PiliPlus上游审查-*.md")),
             docs / "上游同步审查-2026-12-24.md", docs / "上游同步台账.md"]
    for path in files + [docs / "codex/STATUS.md"]:
        if not path.exists():
            continue
        text = read(path)
        if path.name == "STATUS.md":
            text = text.partition("## 上游同步持久化排除清单")[2].split("\n## ")[0]
        for token in re.findall(r"\b[0-9a-f]{8,40}\b", text):
            refs[token] = path.name
    return refs


def baseline():
    """分别核对正式发布、远端主线和本地 HEAD，标注标签必须解引用。"""
    tag = github("maxzrb/PiliExo", "releases/latest")["tag_name"]
    require(re.fullmatch(r"v[\w.-]+", tag), "请手工核对最新正式版本")
    ref = f"refs/tags/{tag}"

    def git(*args):
        return subprocess.check_output(["git", *args], cwd=ROOT, timeout=30,
                                       encoding="utf-8", errors="replace").strip()

    remote = git("ls-remote", "origin", "refs/heads/main", ref, ref + "^{}")
    refs = {name: sha for sha, name in (line.split() for line in remote.splitlines())}
    source = refs.get(ref + "^{}") or refs[ref]
    dirty = "有未提交改动" if git("--no-optional-locks", "status", "--porcelain") else "干净"
    return (f"正式版 {tag} 源码 {source}，origin/main {refs['refs/heads/main']}，"
            f"本地 HEAD {git('rev-parse', 'HEAD')}（{dirty}）")


def draft(ranges, snapshots, rounds, local):
    known = {row[0]: f"{path.stem} {code}" for path, _, rows in rounds for code, row in rows.items()}
    legacy = old_refs(ROOT / "docs")
    lines = [f"# PiliPlus 与 PiliNara 上游审查　{datetime.now(CST):%Y-%m-%d}",
             "", "## 范围与计数", "", local, "",
             "| 范围 | 固定起止点，左开右闭 | 提交数 |", "|---|---|---:|"]
    tables = []
    for key, repo in REPOS.items():
        name = NAMES[key]
        base, head = ranges[key]
        commits = members(snapshots[key], base, head)
        url = f"https://github.com/{repo}"
        lines.append(f"| [{name} 对比]({url}/compare/{base}...{head}) | "
                     f"`{base[:9]}` → `{head[:9]}` | {len(commits)} |")
        tables.extend(["", f"## {name} 逐笔表", "", HEADER])
        for i, item in enumerate(commits, 1):
            code = f"{key}{i:02d}"
            sha = item["sha"]
            title = html.escape(item["commit"]["message"].split("\n")[0]).replace("|", "｜")
            title = title.replace("[", "［").replace("]", "］").replace("`", "｀")
            note = "待核对"
            if sha in known:
                note += f" · 同 SHA 见 {known[sha]}"
            else:
                for length in range(40, 7, -1):
                    if sha[:length] in legacy:
                        note += f" · 历史线索 {legacy[sha[:length]]}"
                        break
            if len(item["parents"]) > 1:
                note += " · 合并提交，逐父检查"
            known[sha] = code
            tables.append(f"| {code} | {day(item)} | [`{sha[:9]}`]({url}/commit/{sha}) | "
                          f"{title or '无标题'} | 待审 | 待审 | {note} |")
    return "\n".join(lines + tables) + "\n"


def scan(cursors, rounds):
    # 查新只读远端，所有快照写入项目临时目录。分支名不假设为 main。
    try:
        local = baseline()
    except (OSError, ValueError, KeyError, subprocess.SubprocessError) as exc:
        local = f"发布基准未确认（{type(exc).__name__}），评估本地覆盖前需另行核实。"
    print(local)
    snapshots, ranges = {}, {}
    for key, repo in REPOS.items():
        base = cursors[key][0]
        head = github(repo, "commits/HEAD")["sha"]
        require(re.fullmatch(SHA, head), f"{repo} 默认分支终点无效")
        ranges[key] = (base, head)
        snapshots[key] = compare(repo, base, head)
        print(f"{repo}  {base[:12]} → {head[:12]}  新增 {snapshots[key]['total_commits']} 笔")
    text = draft(ranges, snapshots, rounds, local)
    tmp = ROOT / "tmp"
    tmp.mkdir(exist_ok=True)
    folder = Path(tempfile.mkdtemp(prefix="upstream-" + datetime.now(CST).strftime("%Y%m%d-"), dir=tmp))
    for key, snapshot in snapshots.items():
        (folder / f"{key.lower()}.json").write_text(json.dumps(snapshot, ensure_ascii=False), encoding="utf-8")
    (folder / "review.md").write_text(text, encoding="utf-8")
    print(f"快照及未审草稿  {folder.relative_to(ROOT)}  台账未变动")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("action", choices=["status", "scan"], nargs="?", default="status")
    parser.add_argument("--pending", action="store_true", help="列出往轮未发布或部分适配的主项")
    parser.add_argument("--verify", type=Path, metavar="目录", help="以快照 p.json、n.json 逐笔核对最新报告")
    args = parser.parse_args()
    try:
        cursors, rounds = history(ROOT)
        summary(cursors, rounds, args.pending)
        if args.verify:
            verify(args.verify, *rounds[-1][1:])
            print("两份快照的提交、日期和顺序均与最新报告一致")
        if args.action == "scan":
            scan(cursors, rounds)
    except (OSError, ValueError, KeyError, TypeError) as exc:
        parser.exit(1, f"未完成核对 · {exc}\n")


if __name__ == "__main__":
    sys.stdout.reconfigure(encoding="utf-8")
    main()
