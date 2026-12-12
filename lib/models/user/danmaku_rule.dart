import 'package:PiliPlus/grpc/bilibili/community/service/dm/v1.pb.dart';
import 'package:PiliPlus/models/user/danmaku_block.dart';

class RuleFilter {
  static final _regExp = RegExp(r'^/(.*)/$');

  List<String> dmFilterString = [];
  List<RegExp> dmRegExp = [];
  Set<String> dmUid = {};

  int count = 0;
  Expando<bool> _matchCache = Expando<bool>();
  bool get isEmpty =>
      dmFilterString.isEmpty && dmRegExp.isEmpty && dmUid.isEmpty;

  RuleFilter(this.dmFilterString, this.dmRegExp, this.dmUid, [int? count]) {
    this.count =
        count ?? dmFilterString.length + dmRegExp.length + dmUid.length;
  }

  RuleFilter.fromRuleTypeEntries(List<List<SimpleRule>> rules) {
    dmFilterString = rules[0].map((e) => e.filter).toList();

    dmRegExp = rules[1]
        .map(
          (e) => RegExp(
            _regExp.matchAsPrefix(e.filter)?.group(1) ?? e.filter,
            caseSensitive: false,
          ),
        )
        .toList();

    dmUid = rules[2].map((e) => e.filter).toSet();

    count = dmFilterString.length + dmRegExp.length + dmUid.length;
  }

  RuleFilter.empty();

  bool addUid(String uid) {
    if (!dmUid.add(uid)) return false;
    count++;
    _matchCache = Expando<bool>();
    return true;
  }

  bool remove(DanmakuElem elem) {
    if (isEmpty) return false;
    final cached = _matchCache[elem];
    if (cached != null) return cached;
    final blocked =
        dmUid.contains(elem.midHash) ||
        dmFilterString.any((i) => elem.content.contains(i)) ||
        dmRegExp.any((i) => i.hasMatch(elem.content));
    _matchCache[elem] = blocked;
    return blocked;
  }
}
