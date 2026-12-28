import 'package:material_ui/material_ui.dart';

import 'package:reintro_log/core/animation/motion.dart';

class ShakeController extends ChangeNotifier {
  AnimationController? _animationController;

  void _attach(AnimationController controller) {
    _animationController = controller;
  }

  void _detach(AnimationController controller) {
    if (_animationController == controller) _animationController = null;
  }

  void shake() => _animationController?.forward(from: 0);

  @override
  void dispose() {
    _animationController = null;
    super.dispose();
  }
}

/// Wraps [child] with a brief horizontal shake played via [controller], to say
/// "no" when a gesture is deliberately ignored.
class Shake extends StatefulWidget {
  final Widget child;
  final ShakeController controller;

  const Shake({super.key, required this.child, required this.controller});

  @override
  State<Shake> createState() => _ShakeState();
}

class _ShakeState extends State<Shake> with SingleTickerProviderStateMixin {
  late final _animationController = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 400),
  );
  late final _offset =
      TweenSequence<double>([
        TweenSequenceItem(tween: Tween(begin: 0.0, end: 8.0), weight: 1),
        TweenSequenceItem(tween: Tween(begin: 8.0, end: -8.0), weight: 1),
        TweenSequenceItem(tween: Tween(begin: -8.0, end: 6.0), weight: 1),
        TweenSequenceItem(tween: Tween(begin: 6.0, end: -6.0), weight: 1),
        TweenSequenceItem(tween: Tween(begin: -6.0, end: 0.0), weight: 1),
      ]).animate(
        CurvedAnimation(parent: _animationController, curve: Curves.easeOut),
      );

  @override
  void initState() {
    super.initState();
    widget.controller._attach(_animationController);
  }

  @override
  void dispose() {
    widget.controller._detach(_animationController);
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Reduced Motion drops only the movement; the hint banner and haptic still
    // say "no".
    final reducedMotion = MediaQuery.disableAnimationsOf(context);
    return AnimatedBuilder(
      animation: _offset,
      builder: (context, child) => Transform.translate(
        offset: Offset(reducedMotion ? 0 : _offset.value, 0),
        child: child,
      ),
      child: widget.child,
    );
  }
}

/// Transient inline warning under a dialog's heading, explaining why a
/// dismissal did nothing. Animates its height to avoid layout jumps.
///
/// The shake and haptic are silent to screen readers, so `Semantics(liveRegion:
/// true)` announces the banner.
class DiscardHintBanner extends StatelessWidget {
  final String message;
  final bool visible;

  const DiscardHintBanner({
    super.key,
    required this.message,
    required this.visible,
  });

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.error;
    return AnimatedSize(
      duration: AppMotion.resolve(context, AppMotion.normal),
      alignment: AlignmentDirectional.topStart,
      child: !visible
          ? const SizedBox.shrink()
          : Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Semantics(
                liveRegion: true,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.info_outline, size: 16, color: color),
                    const SizedBox(width: 6),
                    Flexible(
                      child: Text(
                        message,
                        style: Theme.of(context).textTheme.bodySmall
                            ?.copyWith(color: color),
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}
