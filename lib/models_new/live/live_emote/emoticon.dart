import 'package:PiliPlus/utils/parse_int.dart';

class Emoticon {
  String? emoji;
  String? url;
  int? width;
  int? height;
  String? emoticonUnique;
  final int? perm;
  final String? unlockShowText;

  // 老接口没有权限字段，保持原来的表情入口。
  bool get locked => perm == 0;
  String get unlockHint => unlockShowText?.trim().isNotEmpty == true
      ? unlockShowText!.trim()
      : '该表情尚未解锁';

  Emoticon({
    this.emoji,
    this.url,
    this.width,
    this.height,
    this.emoticonUnique,
    this.perm,
    this.unlockShowText,
  });

  factory Emoticon.fromJson(Map<String, dynamic> json) => Emoticon(
    emoji: json['emoji'] as String?,
    url: json['url'] as String?,
    width: json['width'] as int?,
    height: json['height'] as int?,
    emoticonUnique: json['emoticon_unique'] as String?,
    perm: safeToInt(json['perm']),
    unlockShowText: json['unlock_show_text'] as String?,
  );
}
