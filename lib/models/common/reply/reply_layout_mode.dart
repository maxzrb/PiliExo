import 'package:PiliPlus/models/common/enum_with_label.dart';

enum ReplyLayoutMode implements EnumWithLabel {
  auto('自动'),
  fullWidth('全宽布局'),
  indented('头像右侧缩进');

  @override
  final String label;
  const ReplyLayoutMode(this.label);
}
