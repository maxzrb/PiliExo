import 'package:PiliPlus/utils/android/launcher_icons.dart';
import 'package:PiliPlus/utils/extension/num_ext.dart';
import 'package:flutter/widgets.dart';

class RoundLauncherIcon extends StatelessWidget {
  const RoundLauncherIcon.about({super.key, required this.fallback})
    : size = 120;

  const RoundLauncherIcon.dynamics({super.key, required this.fallback})
    : size = 38;

  final double size;
  final Widget fallback;

  @override
  Widget build(BuildContext context) {
    final dark = MediaQuery.platformBrightnessOf(context) == Brightness.dark;
    return SizedBox.square(
      dimension: size,
      child: ValueListenableBuilder(
        valueListenable: LauncherIcons.active,
        builder: (context, future, _) => FutureBuilder(
          future: future,
          builder: (context, snapshot) {
            if (snapshot.hasError) return fallback;
            final pair = snapshot.data;
            if (pair == null) return const SizedBox.shrink();
            return ClipOval(
              child: Image.memory(
                dark ? pair.dark : pair.light,
                cacheWidth: size.cacheSize(context),
                gaplessPlayback: true,
                excludeFromSemantics: true,
              ),
            );
          },
        ),
      ),
    );
  }
}
