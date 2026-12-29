import 'package:PiliPlus/grpc/bilibili/main/community/reply/v1.pb.dart'
    show Content, MemberV2_Basic, ReplyInfo;
import 'package:fixnum/fixnum.dart' show Int64;

extension ReplyAuthor on ReplyInfo {
  // 新接口只带 memberV2，旧缓存和回复树补出的父节点可能只带 member。
  Int64 get authorMid {
    final id = memberV2.basic.mid;
    if (id > 0) return id;
    return mid > 0 ? mid : member.mid;
  }

  String get authorName =>
      memberV2.basic.name.isNotEmpty ? memberV2.basic.name : member.name;

  MemberV2_Basic get authorBasic {
    final basic = memberV2.basic;
    if (basic.name.isNotEmpty || !hasMember()) return basic;
    return MemberV2_Basic(
      mid: authorMid,
      name: member.name,
      face: member.face,
      level: member.level,
    );
  }

  Content get displayedContent =>
      replyControl.showTranslation && translatedContent.message.isNotEmpty
      ? translatedContent
      : content;
}
