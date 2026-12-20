import 'package:PiliPlus/http/member.dart';
import 'package:material_ui/material_ui.dart';

import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';

// 含分组、转义、字符集或空分支的旧规则作为整体编辑，避免改变匹配语义。
List<String> splitPatterns(String pattern) {
  if (pattern.isEmpty) return [];
  final parts = pattern.split('|');
  if (parts.contains('') || pattern.contains(RegExp(r'[\\(\[]'))) {
    return [pattern];
  }
  return parts;
}

List<String> splitUids(String input) {
  final ids = <String>{};
  for (final token in input.split(RegExp(r'[\s,，]+'))) {
    if (token.isEmpty) continue;
    final id = int.tryParse(token, radix: 10);
    if (id == null || id <= 0) throw const FormatException('UID 应为正整数');
    ids.add(id.toString());
  }
  return ids.toList();
}

bool validPattern(String value) {
  try {
    RegExp(value, caseSensitive: false);
    return true;
  } on FormatException {
    return false;
  }
}

class ListEditorDialog extends StatefulWidget {
  final String title;
  final List<String> initialItems;
  final String hintText;
  final String? searchHint;
  final String itemLabel;
  final bool allowEdit;

  const ListEditorDialog({
    super.key,
    required this.title,
    required this.initialItems,
    this.hintText = '点击添加按钮添加项目',
    this.searchHint,
    this.itemLabel = '项目',
    this.allowEdit = true,
  });

  @override
  State<ListEditorDialog> createState() => _ListEditorDialogState();
}

class _ListEditorDialogState extends State<ListEditorDialog> {
  late List<String> _items;
  late List<TextEditingController> _controllers;
  final TextEditingController _addController = TextEditingController();
  final _searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  bool _searching = false;
  final FocusNode _addFocusNode = FocusNode();
  final Set<int> _invalidPatternIndexes = {};
  String? _addError;

  @override
  void initState() {
    super.initState();
    _items = List<String>.from(widget.initialItems);
    _controllers = _items.map((e) => TextEditingController(text: e)).toList();
    _revalidatePatterns();
    if (!widget.allowEdit) _lookupNames(widget.initialItems);
  }

  final _names = <String, String>{};

  Future<void> _lookupNames(List<String> ids) async {
    // 仅为本次编辑补充昵称，网络不可用时仍可使用 UID。
    for (final uid in ids.take(50)) {
      if (!mounted) return;
      try {
        final response = await MemberHttp.memberCardInfo(mid: int.parse(uid));
        final name = response.dataOrNull?.card?.name;
        if (!mounted) return;
        if (name != null) setState(() => _names[uid] = name);
      } on Exception {
        return;
      }
    }
  }

  /// 整表重算，仅在增删项时调用：下标会移位，无法逐项维护。
  void _revalidatePatterns() {
    _invalidPatternIndexes.clear();
    if (!widget.allowEdit) return;
    for (int i = 0; i < _items.length; i++) {
      if (!validPattern(_items[i])) _invalidPatternIndexes.add(i);
    }
  }

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    _addController.dispose();
    _searchController.dispose();
    _scrollController.dispose();
    _addFocusNode.dispose();
    super.dispose();
  }

  bool _addItem({bool saving = false}) {
    final input = _addController.text;
    if (input.isEmpty) return true;
    final List<String> additions;
    try {
      additions = widget.allowEdit ? splitPatterns(input) : splitUids(input);
    } on FormatException catch (error) {
      setState(() => _addError = error.message);
      return false;
    }
    if (!widget.allowEdit) additions.removeWhere(_items.toSet().contains);
    setState(() {
      _items.addAll(additions);
      _controllers.addAll(
        additions.map((text) => TextEditingController(text: text)),
      );
      _addController.clear();
      _addError = null;
      _revalidatePatterns();
    });
    if (!widget.allowEdit && !saving) _lookupNames(additions);
    return true;
  }

  void _commitEdit(int index) {
    setState(() {
      final value = _controllers[index].text;
      _items[index] = value;
      if (validPattern(value)) {
        _invalidPatternIndexes.remove(index);
      } else {
        _invalidPatternIndexes.add(index);
      }
    });
  }

  void _removeItem(int index) {
    _controllers[index].dispose();
    setState(() {
      _items.removeAt(index);
      _controllers.removeAt(index);
      if (_items.isEmpty) {
        _searching = false;
        _searchController.clear();
      }
      _revalidatePatterns();
    });
  }

  String? _errorTextOf(int index) {
    if (_invalidPatternIndexes.contains(index)) return '无效的正则表达式';
    return null;
  }

  void _resetScroll() {
    if (_scrollController.hasClients) {
      _scrollController.jumpTo(0);
    }
  }

  void _exitSearch() {
    if (!_searching) return;
    setState(() {
      _searching = false;
      _searchController.clear();
    });
    _resetScroll();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final query = _searchController.text.trim().toLowerCase();
    final matches = query.isEmpty
        ? null
        : [
            for (final (index, item) in _items.indexed)
              if (item.toLowerCase().contains(query) ||
                  (_names[item]?.toLowerCase().contains(query) ?? false))
                index,
          ];
    return AlertDialog(
      title: Row(
        children: [
          Expanded(child: Text(widget.title)),
          if (_items.isNotEmpty && !_searching)
            IconButton(
              tooltip: '清空列表',
              icon: const Icon(Icons.delete_sweep_outlined),
              onPressed: () => setState(() {
                for (final controller in _controllers) {
                  controller.dispose();
                }
                _controllers.clear();
                _items.clear();
                _invalidPatternIndexes.clear();
              }),
            ),
          if (_items.isNotEmpty || _searching)
            IconButton(
              tooltip: _searching ? '退出筛选' : '筛选',
              icon: Icon(_searching ? Icons.close : Icons.search),
              visualDensity: VisualDensity.compact,
              onPressed: () {
                setState(() {
                  _searching = !_searching;
                  _searchController.clear();
                });
                _resetScroll();
              },
            ),
        ],
      ),
      contentPadding: const EdgeInsets.fromLTRB(24, 12, 24, 0),
      content: SizedBox(
        width: double.maxFinite,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (_searching)
              TextField(
                controller: _searchController,
                autofocus: true,
                textInputAction: TextInputAction.search,
                decoration: InputDecoration(
                  hintText: widget.searchHint ?? '筛选${widget.itemLabel}',
                  isDense: true,
                  suffixIcon: _searchController.text.isEmpty
                      ? null
                      : IconButton(
                          tooltip: '清空筛选',
                          icon: const Icon(Icons.clear),
                          onPressed: () {
                            setState(_searchController.clear);
                            _resetScroll();
                          },
                        ),
                ),
                onChanged: (_) {
                  setState(() {});
                  _resetScroll();
                },
              )
            else
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: TextField(
                      controller: _addController,
                      minLines: 1,
                      maxLines: 3,
                      focusNode: _addFocusNode,
                      decoration: InputDecoration(
                        hintText: widget.hintText,
                        isDense: true,
                        errorText: _addError,
                      ),
                      onChanged: (_) {
                        if (_addError != null) setState(() => _addError = null);
                      },
                      onSubmitted: (_) => _addItem(),
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton(
                    icon: const Icon(Icons.add_circle_outline),
                    onPressed: _addItem,
                    tooltip: '添加',
                  ),
                ],
              ),
            const SizedBox(height: 12),
            if (_items.isEmpty || matches?.isEmpty == true)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: Center(
                  child: Text(
                    _items.isEmpty ? '暂无${widget.itemLabel}' : '没有匹配的结果',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.outline,
                    ),
                  ),
                ),
              )
            else
              Flexible(
                child: Container(
                  constraints: const BoxConstraints(maxHeight: 300),
                  child: ListView.builder(
                    controller: _scrollController,
                    shrinkWrap: true,
                    itemCount: matches?.length ?? _items.length,
                    itemBuilder: (context, position) {
                      final index = matches?[position] ?? position;
                      return Card(
                        key: ObjectKey(_controllers[index]),
                        margin: const EdgeInsets.only(bottom: 8),
                        child: ListTile(
                          dense: true,
                          contentPadding: const EdgeInsets.only(
                            left: 12,
                            right: 4,
                            top: 4,
                            bottom: 4,
                          ),
                          title: widget.allowEdit
                              ? TextField(
                                  controller: _controllers[index],
                                  maxLines: null,
                                  style: theme.textTheme.bodyMedium,
                                  decoration: InputDecoration(
                                    isDense: true,
                                    border: InputBorder.none,
                                    contentPadding: EdgeInsets.zero,
                                    errorText: _errorTextOf(index),
                                  ),
                                  onChanged: (_) => _commitEdit(index),
                                )
                              : SelectableText(
                                  [
                                    _items[index],
                                    ?_names[_items[index]],
                                  ].join('  '),
                                  style: theme.textTheme.bodyMedium,
                                ),
                          trailing: IconButton(
                            icon: const Icon(Icons.delete_outline, size: 20),
                            onPressed: () => _removeItem(index),
                            tooltip: '删除',
                            padding: EdgeInsets.zero,
                            constraints: const BoxConstraints(
                              minWidth: 32,
                              minHeight: 32,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
          ],
        ),
      ),
      actionsPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      actions: [
        TextButton(
          onPressed: Get.back,
          child: Text(
            '取消',
            style: TextStyle(color: theme.colorScheme.outline),
          ),
        ),
        FilledButton(
          onPressed: () {
            _exitSearch();
            if (!_addItem(saving: true)) return;
            final items = _items.where((item) => item.isNotEmpty).toList();
            if (widget.allowEdit &&
                (_invalidPatternIndexes.isNotEmpty ||
                    !validPattern(items.join('|')))) {
              SmartDialog.showToast('关键词规则格式错误');
              return;
            }
            Navigator.pop(context, items);
          },
          child: const Text('保存'),
        ),
      ],
    );
  }
}
