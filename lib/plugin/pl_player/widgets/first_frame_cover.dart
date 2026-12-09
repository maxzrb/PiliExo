import 'package:flutter/widgets.dart';

/// 纹理已分配尺寸但还未提交首帧时，保留播放器底色。
class FirstFrameCover extends StatefulWidget {
  const FirstFrameCover({
    super.key,
    required this.firstFrame,
    required this.color,
    required this.child,
    this.onReveal,
    this.revealDelay = Duration.zero,
  });

  final Future<void> firstFrame;
  final Color color;
  final Widget child;
  final VoidCallback? onReveal;
  final Duration revealDelay;

  @override
  State<FirstFrameCover> createState() => _FirstFrameCoverState();
}

class _FirstFrameCoverState extends State<FirstFrameCover> {
  late Future<void> _ready;

  @override
  void initState() {
    super.initState();
    _ready = _waitForFirstFrame();
  }

  @override
  void didUpdateWidget(FirstFrameCover oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.firstFrame != widget.firstFrame) {
      _ready = _waitForFirstFrame();
    }
  }

  Future<void> _waitForFirstFrame() async {
    await widget.firstFrame;
    if (widget.revealDelay > Duration.zero) {
      await Future<void>.delayed(widget.revealDelay);
    }
    if (mounted) {
      widget.onReveal?.call();
    }
  }

  @override
  Widget build(BuildContext context) {
    final coverColor = widget.color.a < 1.0
        ? const Color(0xFF000000)
        : widget.color;
    return FutureBuilder<void>(
      future: _ready,
      builder: (context, snapshot) => Stack(
        fit: StackFit.passthrough,
        children: [
          widget.child,
          if (snapshot.connectionState != ConnectionState.done)
            Positioned.fill(
              child: IgnorePointer(child: ColoredBox(color: coverColor)),
            ),
        ],
      ),
    );
  }
}
