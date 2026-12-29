import 'dart:convert';

import 'package:PiliPlus/grpc/bilibili/main/community/reply/v1.pb.dart';
import 'package:PiliPlus/utils/reply_author.dart';
import 'package:PiliPlus/utils/request_utils.dart';
import 'package:fixnum/fixnum.dart';
import 'package:flutter_test/flutter_test.dart';

import '../fixtures/upstream_20261229/samples.dart';

void main() {
  test('新发评论同时提供两版作者、勋章和表情，不修改原响应', () {
    final raw = samples['reply'];
    final before = jsonEncode(raw);
    final item = RequestUtils.replyCast(raw);
    final m = item.memberV2;
    expect([
      item.authorMid.toInt(),
      item.authorName,
      item.authorBasic.face,
      item.authorBasic.level.toInt(),
      m.vip.status.toInt(),
      m.vip.type.toInt(),
      m.official.verifyType.toInt(),
      m.senior.isSeniorMember,
      m.garb.pendantImage,
      m.garb.cardImage,
      m.garb.cardNumber,
      m.garb.fanNumPrefix,
      m.garb.cardFanColor,
      m.medal.name,
      m.medal.level.toInt(),
      m.medal.colorStart.toInt(),
      m.medal.colorName.toInt(),
    ], expected['reply']['author']);
    expect(item.member.mid, item.authorMid);
    expect(item.member.name, item.authorName);
    expect(item.content.emotes['[笑]']?.size.toInt(), 2);
    expect(jsonEncode(raw), before);
  });
  test('旧缓存、纯 V2 和缺可选资料的评论仍能定位作者', () {
    final old = ReplyInfo(
      member: Member(
        mid: Int64(42),
        name: '旧昵称',
        face: 'face',
        level: Int64(3),
      ),
    );
    expect(
      [old.authorMid.toInt(), old.authorBasic.name, old.authorBasic.face],
      [42, '旧昵称', 'face'],
    );
    final fresh = ReplyInfo(
      memberV2: MemberV2(
        basic: MemberV2_Basic(mid: Int64(23), name: '小明'),
      ),
    );
    expect(fresh.authorMid.toInt(), 23);
    expect(fresh.authorName, '小明');
    final sparse = RequestUtils.replyCast({
      'rpid': 1,
      'mid': 23,
      'content': {'message': '好'},
      'member': {'uname': '小明'},
    });
    expect(sparse.authorName, fresh.authorName);
    expect(sparse.authorMid, fresh.authorMid);
    expect(sparse.memberV2.hasMedal(), isFalse);
  });
  test('翻译开关可逆，空译文仍显示正文', () {
    final reply = RequestUtils.replyCast(samples['reply'])
      ..replyControl = ReplyControl()
      ..translatedContent = Content(message: '翻译');
    final messages = [reply.displayedContent.message];
    reply.replyControl.showTranslation = true;
    messages.add(reply.displayedContent.message);
    reply.replyControl.showTranslation = false;
    messages.add(reply.displayedContent.message);
    reply.replyControl.showTranslation = true;
    reply.translatedContent.clearMessage();
    messages.add(reply.displayedContent.message);
    expect(messages, expected['reply']['translations']);
  });
}
