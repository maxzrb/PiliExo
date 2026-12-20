import 'dart:convert';
import 'dart:io';

import 'package:PiliPlus/common/widgets/gesture/immediate_tap_gesture_recognizer.dart';
import 'package:PiliPlus/common/widgets/gesture/player_gesture_recognizer.dart';
import 'package:PiliPlus/common/widgets/gesture/two_finger_double_tap_gesture_recognizer.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  Widget buildHarness({
    required VoidCallback onTwoFingerDoubleTap,
    VoidCallback? onTapUp,
    VoidCallback? onDoubleTapDown,
    VoidCallback? onScaleUpdate,
    bool includeDoubleTap = true,
    bool standalone = false,
  }) {
    late TwoFingerDoubleTapGestureRecognizer twoFinger;
    ImmediateTapGestureRecognizer? tap;
    DoubleTapGestureRecognizer? doubleTap;
    PlayerScaleGestureRecognizer? scale;

    return _GestureHarness(
      onInit: () {
        twoFinger = TwoFingerDoubleTapGestureRecognizer(
          onTwoFingerDoubleTap: onTwoFingerDoubleTap,
        );
        if (!standalone) {
          tap = ImmediateTapGestureRecognizer(
            onTapUp: (_) => onTapUp?.call(),
          );
          if (includeDoubleTap) {
            doubleTap = DoubleTapGestureRecognizer()
              ..onDoubleTapDown = ((_) => onDoubleTapDown?.call())
              ..onDoubleTap = () {};
          }
          scale = PlayerScaleGestureRecognizer()
            ..onStart = (_) {}
            ..onUpdate = ((_) => onScaleUpdate?.call())
            ..onEnd = (_) {};
        }
      },
      onPointerDown: (event) {
        twoFinger.addPointer(event);
        tap?.addPointer(event);
        doubleTap?.addPointer(event);
        scale?.addPointer(event);
      },
      onDispose: () {
        twoFinger.dispose();
        tap?.dispose();
        doubleTap?.dispose();
        scale?.dispose();
      },
    );
  }

  Future<void> performTwoFingerTap(
    WidgetTester tester, {
    Offset first = const Offset(200, 200),
    Offset second = const Offset(235, 200),
    Duration hold = const Duration(milliseconds: 40),
  }) async {
    final g1 = await tester.startGesture(first);
    await tester.pump(const Duration(milliseconds: 10));
    final g2 = await tester.startGesture(second);
    await tester.pump(hold);
    await g1.up();
    await tester.pump(const Duration(milliseconds: 10));
    await g2.up();
  }

  testWidgets('双指触控时间序列', (tester) async {
    final samples = jsonDecode(
      File('test/fixtures/two-finger.json').readAsStringSync(),
    );
    final reference = jsonDecode(
      File('test/ref/fate/two-finger').readAsStringSync(),
    );
    final counts = <int>[];
    for (final gap in samples) {
      var count = 0;
      await tester.pumpWidget(
        buildHarness(onTwoFingerDoubleTap: () => count++),
      );
      await performTwoFingerTap(tester);
      await tester.pump(Duration(milliseconds: gap));
      await performTwoFingerTap(tester);
      await tester.pump(const Duration(milliseconds: 600));
      counts.add(count);
      await tester.pumpWidget(const SizedBox.shrink());
    }
    expect(counts, reference);
  });

  testWidgets(
    'fires onTwoFingerDoubleTap without triggering tap, doubleTap, or scale',
    (tester) async {
      var twoFingerCount = 0;
      var tapCount = 0;
      var doubleTapCount = 0;
      var scaleCount = 0;

      await tester.pumpWidget(
        buildHarness(
          onTwoFingerDoubleTap: () => twoFingerCount++,
          onTapUp: () => tapCount++,
          onDoubleTapDown: () => doubleTapCount++,
          onScaleUpdate: () => scaleCount++,
        ),
      );

      final g1 = await tester.startGesture(const Offset(200, 200));
      await tester.pump(const Duration(milliseconds: 20));
      final g2 = await tester.startGesture(const Offset(230, 200));
      await tester.pump(const Duration(milliseconds: 40));
      await g1.up();
      await tester.pump(const Duration(milliseconds: 15));
      await g2.up();
      await tester.pump(const Duration(milliseconds: 120));

      expect(twoFingerCount, 0);
      expect(tapCount, 0);
      expect(doubleTapCount, 0);
      expect(scaleCount, 0);

      final g3 = await tester.startGesture(const Offset(205, 205));
      await tester.pump(const Duration(milliseconds: 15));
      final g4 = await tester.startGesture(const Offset(235, 205));
      await tester.pump(const Duration(milliseconds: 40));
      await g3.up();
      await tester.pump(const Duration(milliseconds: 15));
      await g4.up();
      await tester.pump(const Duration(milliseconds: 500));

      expect(twoFingerCount, 1);
      expect(tapCount, 0);
      expect(doubleTapCount, 0);
      expect(scaleCount, 0);
    },
  );

  testWidgets('does not fire on single two-finger tap', (tester) async {
    var twoFingerCount = 0;
    var tapCount = 0;
    var doubleTapCount = 0;

    await tester.pumpWidget(
      buildHarness(
        onTwoFingerDoubleTap: () => twoFingerCount++,
        onTapUp: () => tapCount++,
        onDoubleTapDown: () => doubleTapCount++,
        onScaleUpdate: () {},
      ),
    );

    final g1 = await tester.startGesture(const Offset(200, 200));
    final g2 = await tester.startGesture(const Offset(240, 200));
    await tester.pump(const Duration(milliseconds: 40));
    await g1.up();
    await g2.up();
    await tester.pump(const Duration(milliseconds: 600));

    expect(twoFingerCount, 0);
    expect(tapCount, 0);
    expect(doubleTapCount, 0);
  });

  testWidgets('preserves single-finger tap and single-finger double-tap', (
    tester,
  ) async {
    var twoFingerCount = 0;
    var tapCount = 0;
    var doubleTapCount = 0;

    await tester.pumpWidget(
      buildHarness(
        onTwoFingerDoubleTap: () => twoFingerCount++,
        onTapUp: () => tapCount++,
        onDoubleTapDown: () => doubleTapCount++,
        onScaleUpdate: () {},
      ),
    );

    await tester.tapAt(const Offset(200, 200));
    await tester.pump(const Duration(milliseconds: 500));
    expect(tapCount, 1);
    expect(doubleTapCount, 0);
    expect(twoFingerCount, 0);

    await tester.tapAt(const Offset(200, 200));
    await tester.pump(const Duration(milliseconds: 80));
    await tester.tapAt(const Offset(200, 200));
    await tester.pump(const Duration(milliseconds: 500));
    expect(doubleTapCount, 1);
    expect(twoFingerCount, 0);
  });

  testWidgets('rejects two-finger pinch so scale recognizer wins', (
    tester,
  ) async {
    var twoFingerCount = 0;
    var scaleCount = 0;

    await tester.pumpWidget(
      buildHarness(
        onTwoFingerDoubleTap: () => twoFingerCount++,
        onTapUp: () {},
        onDoubleTapDown: () {},
        onScaleUpdate: () => scaleCount++,
      ),
    );

    final g1 = await tester.startGesture(const Offset(200, 200));
    final g2 = await tester.startGesture(const Offset(260, 200));
    await tester.pump(const Duration(milliseconds: 20));
    await g1.moveBy(const Offset(-40, 0));
    await g2.moveBy(const Offset(40, 0));
    await tester.pump(const Duration(milliseconds: 20));
    await g1.up();
    await g2.up();
    await tester.pump(const Duration(milliseconds: 500));

    expect(twoFingerCount, 0);
    expect(scaleCount, greaterThan(0));
  });

  testWidgets(
    'does not fire when gap between two-finger taps exceeds timeout',
    (
      tester,
    ) async {
      var twoFingerCount = 0;

      await tester.pumpWidget(
        buildHarness(
          onTwoFingerDoubleTap: () => twoFingerCount++,
          onTapUp: () {},
          onDoubleTapDown: () {},
          onScaleUpdate: () {},
        ),
      );

      final g1 = await tester.startGesture(const Offset(200, 200));
      final g2 = await tester.startGesture(const Offset(240, 200));
      await tester.pump(const Duration(milliseconds: 40));
      await g1.up();
      await g2.up();

      await tester.pump(const Duration(milliseconds: 500));

      final g3 = await tester.startGesture(const Offset(200, 200));
      final g4 = await tester.startGesture(const Offset(240, 200));
      await tester.pump(const Duration(milliseconds: 40));
      await g3.up();
      await g4.up();
      await tester.pump(const Duration(milliseconds: 500));

      expect(twoFingerCount, 0);
    },
  );

  testWidgets(
    'fires when second tap starts within 400ms and ends across the 400ms boundary',
    (tester) async {
      var twoFingerCount = 0;

      await tester.pumpWidget(
        buildHarness(
          onTwoFingerDoubleTap: () => twoFingerCount++,
        ),
      );

      await performTwoFingerTap(tester);

      await tester.pump(const Duration(milliseconds: 350));
      final g3 = await tester.startGesture(const Offset(200, 200));
      final g4 = await tester.startGesture(const Offset(240, 200));
      await tester.pump(const Duration(milliseconds: 100));
      await g3.up();
      await g4.up();
      await tester.pump(const Duration(milliseconds: 500));

      expect(twoFingerCount, 1);
    },
  );

  testWidgets(
    'works in live-room recognizer set (no DoubleTap) and does not preempt scale when one finger lifts early',
    (tester) async {
      var twoFingerCount = 0;
      var tapCount = 0;
      var scaleCount = 0;

      await tester.pumpWidget(
        buildHarness(
          includeDoubleTap: false,
          onTwoFingerDoubleTap: () => twoFingerCount++,
          onTapUp: () => tapCount++,
          onScaleUpdate: () => scaleCount++,
        ),
      );

      await performTwoFingerTap(tester);
      await tester.pump(const Duration(milliseconds: 100));
      await performTwoFingerTap(tester);
      await tester.pump(const Duration(milliseconds: 500));
      expect(twoFingerCount, 1);
      expect(tapCount, 0);
      expect(scaleCount, 0);

      final g1 = await tester.startGesture(const Offset(200, 200));
      final g2 = await tester.startGesture(const Offset(240, 200));
      await tester.pump(const Duration(milliseconds: 20));
      await g1.up();
      await tester.pump(const Duration(milliseconds: 20));
      await g2.moveBy(const Offset(60, 0));
      await tester.pump(const Duration(milliseconds: 20));
      await g2.up();
      await tester.pump(const Duration(milliseconds: 500));
      expect(twoFingerCount, 1);
      expect(scaleCount, greaterThan(0));

      final g3 = await tester.startGesture(const Offset(200, 200));
      final g4 = await tester.startGesture(const Offset(240, 200));
      await tester.pump(const Duration(milliseconds: 20));
      await g3.up();
      await tester.pump(const Duration(milliseconds: 350));
      await g4.up();
      await tester.pump(const Duration(milliseconds: 500));
      expect(twoFingerCount, 1);

      await performTwoFingerTap(tester);
      await tester.pump(const Duration(milliseconds: 100));
      await performTwoFingerTap(tester);
      await tester.pump(const Duration(milliseconds: 500));
      expect(twoFingerCount, 2);
    },
  );

  testWidgets(
    'recovers cleanly after pinch, three-finger touch, and cancel',
    (tester) async {
      var twoFingerCount = 0;

      await tester.pumpWidget(
        buildHarness(
          onTwoFingerDoubleTap: () => twoFingerCount++,
        ),
      );

      final p1 = await tester.startGesture(const Offset(200, 200));
      final p2 = await tester.startGesture(const Offset(250, 200));
      await p1.moveBy(const Offset(-40, 0));
      await p2.moveBy(const Offset(40, 0));
      await p1.up();
      await p2.up();
      await tester.pump(const Duration(milliseconds: 100));

      await performTwoFingerTap(tester);
      await tester.pump(const Duration(milliseconds: 100));
      await performTwoFingerTap(tester);
      await tester.pump(const Duration(milliseconds: 500));
      expect(twoFingerCount, 1);

      final t1 = await tester.startGesture(const Offset(180, 200));
      final t2 = await tester.startGesture(const Offset(220, 200));
      final t3 = await tester.startGesture(const Offset(260, 200));
      await tester.pump(const Duration(milliseconds: 20));
      await t3.up();
      final t4 = await tester.startGesture(const Offset(280, 200));
      await tester.pump(const Duration(milliseconds: 20));
      await t1.up();
      await t2.up();
      await t4.up();
      await tester.pump(const Duration(milliseconds: 100));

      await performTwoFingerTap(tester);
      await tester.pump(const Duration(milliseconds: 100));
      await performTwoFingerTap(tester);
      await tester.pump(const Duration(milliseconds: 500));
      expect(twoFingerCount, 2);

      final c1 = await tester.startGesture(const Offset(200, 200));
      final c2 = await tester.startGesture(const Offset(240, 200));
      await tester.pump(const Duration(milliseconds: 20));
      await c1.cancel();
      await c2.up();
      await tester.pump(const Duration(milliseconds: 500));

      await performTwoFingerTap(tester);
      await tester.pump(const Duration(milliseconds: 100));
      await performTwoFingerTap(tester);
      await tester.pump(const Duration(milliseconds: 500));
      expect(twoFingerCount, 3);
    },
  );

  testWidgets('recovers cleanly after slop when mounted standalone', (
    tester,
  ) async {
    var standaloneCount = 0;
    await tester.pumpWidget(
      buildHarness(
        standalone: true,
        onTwoFingerDoubleTap: () => standaloneCount++,
      ),
    );

    final s1 = await tester.startGesture(const Offset(200, 200));
    final s2 = await tester.startGesture(const Offset(240, 200));
    await s1.moveBy(const Offset(40, 0));
    await s1.up();
    await s2.up();
    await tester.pump(const Duration(milliseconds: 100));

    await performTwoFingerTap(tester);
    await tester.pump(const Duration(milliseconds: 100));
    await performTwoFingerTap(tester);
    await tester.pump(const Duration(milliseconds: 500));
    expect(standaloneCount, 1);
  });

  testWidgets(
    'resets pending double-tap if another recognizer wins in between',
    (tester) async {
      var twoFingerCount = 0;
      var scaleCount = 0;

      await tester.pumpWidget(
        buildHarness(
          onTwoFingerDoubleTap: () => twoFingerCount++,
          onScaleUpdate: () => scaleCount++,
        ),
      );

      await performTwoFingerTap(tester);
      await tester.pump(const Duration(milliseconds: 50));

      final drag = await tester.startGesture(const Offset(200, 200));
      await tester.pump(const Duration(milliseconds: 10));
      await drag.moveBy(const Offset(60, 0));
      await tester.pump(const Duration(milliseconds: 10));
      await drag.up();
      await tester.pump(const Duration(milliseconds: 50));
      expect(scaleCount, greaterThan(0));

      await performTwoFingerTap(tester);
      await tester.pump(const Duration(milliseconds: 500));
      expect(twoFingerCount, 0);
    },
  );

  testWidgets(
    'rejects alternating three fingers within maxTapDuration',
    (tester) async {
      var twoFingerCount = 0;

      await tester.pumpWidget(
        buildHarness(
          onTwoFingerDoubleTap: () => twoFingerCount++,
        ),
      );

      final p1 = await tester.startGesture(const Offset(180, 200));
      await tester.pump(const Duration(milliseconds: 20));
      final p2 = await tester.startGesture(const Offset(220, 200));
      await tester.pump(const Duration(milliseconds: 20));
      await p2.up();
      await tester.pump(const Duration(milliseconds: 20));
      final p3 = await tester.startGesture(const Offset(260, 200));
      await tester.pump(const Duration(milliseconds: 20));
      await p3.up();
      await tester.pump(const Duration(milliseconds: 20));
      await p1.up();
      await tester.pump(const Duration(milliseconds: 100));

      await performTwoFingerTap(tester);
      await tester.pump(const Duration(milliseconds: 500));
      expect(twoFingerCount, 0);
    },
  );

  testWidgets(
    'releases held pointer arena on self-rejection and dispose so competing recognizers sweep',
    (tester) async {
      late TwoFingerDoubleTapGestureRecognizer twoFinger;
      late _PassiveArenaMember passiveA;
      late _PassiveArenaMember passiveB;
      var twoFingerDisposed = false;

      await tester.pumpWidget(
        _GestureHarness(
          onInit: () {
            twoFinger = TwoFingerDoubleTapGestureRecognizer(
              onTwoFingerDoubleTap: () {},
            );
            passiveA = _PassiveArenaMember();
            passiveB = _PassiveArenaMember();
          },
          onPointerDown: (event) {
            if (!twoFingerDisposed) {
              twoFinger.addPointer(event);
            }
            passiveA.addPointer(event);
            passiveB.addPointer(event);
          },
          onDispose: () {
            if (!twoFingerDisposed) {
              twoFinger.dispose();
            }
            passiveA.dispose();
            passiveB.dispose();
          },
        ),
      );

      final g1 = await tester.startGesture(
        const Offset(200, 200),
        pointer: 101,
      );
      final g2 = await tester.startGesture(
        const Offset(240, 200),
        pointer: 102,
      );
      await tester.pump(const Duration(milliseconds: 20));
      await g1.up();
      expect(passiveA.acceptedPointers, isEmpty);

      await g2.moveBy(const Offset(50, 0));
      await tester.pump();
      expect(passiveA.acceptedPointers, contains(101));

      await g2.up();
      await tester.pump();

      passiveA.acceptedPointers.clear();
      final g3 = await tester.startGesture(
        const Offset(200, 200),
        pointer: 103,
      );
      final g4 = await tester.startGesture(
        const Offset(240, 200),
        pointer: 104,
      );
      await tester.pump(const Duration(milliseconds: 20));
      await g3.up();
      expect(passiveA.acceptedPointers, isEmpty);

      twoFinger.dispose();
      twoFingerDisposed = true;
      await tester.pump();
      expect(passiveA.acceptedPointers, contains(103));

      await g4.up();
      await tester.pump();
    },
  );
}

class _PassiveArenaMember extends GestureRecognizer {
  final List<int> acceptedPointers = <int>[];

  @override
  void addAllowedPointer(PointerDownEvent event) {
    GestureBinding.instance.gestureArena.add(event.pointer, this);
  }

  @override
  void acceptGesture(int pointer) {
    acceptedPointers.add(pointer);
  }

  @override
  void rejectGesture(int pointer) {}

  @override
  String get debugDescription => 'passive arena member';
}

class _GestureHarness extends StatefulWidget {
  final VoidCallback onInit;
  final ValueChanged<PointerDownEvent> onPointerDown;
  final VoidCallback onDispose;

  const _GestureHarness({
    required this.onInit,
    required this.onPointerDown,
    required this.onDispose,
  });

  @override
  State<_GestureHarness> createState() => _GestureHarnessState();
}

class _GestureHarnessState extends State<_GestureHarness> {
  @override
  void initState() {
    super.initState();
    widget.onInit();
  }

  @override
  void dispose() {
    widget.onDispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Listener(
        behavior: HitTestBehavior.opaque,
        onPointerDown: widget.onPointerDown,
        child: const SizedBox.expand(),
      ),
    );
  }
}
