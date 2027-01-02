import 'package:material_ui/material_ui.dart';

class AppMotion {
  AppMotion._();

  static const fast = Duration(milliseconds: 150);
  static const normal = Duration(milliseconds: 220);

  static const entranceCurve = Curves.easeOutCubic;
  static const exitCurve = Curves.easeInCubic;
  static const pressCurve = Curves.easeOut;

  /// Reveal duration for chart bars and donuts; a data reveal reads better
  /// slightly slower than UI motion. Pairs with [entranceCurve].
  static const chartReveal = Duration(milliseconds: 700);

  /// Per-item stagger for entrance animations, capped by [staggerFor] so long
  /// lists don't delay late items.
  static const staggerStep = Duration(milliseconds: 40);
  static const _maxStagger = Duration(milliseconds: 320);

  static Duration staggerFor(int index) {
    final ms = staggerStep.inMilliseconds * index;
    return Duration(milliseconds: ms.clamp(0, _maxStagger.inMilliseconds));
  }

  /// Returns [Duration.zero] when the OS or the app's Reduced Motion setting
  /// asks for it.
  static Duration resolve(BuildContext context, Duration duration) {
    return MediaQuery.disableAnimationsOf(context) ? Duration.zero : duration;
  }
}

/// Fades and slides [child] up into place once, on first mount. [delay]
/// staggers sequences (see [AppMotion.staggerFor]).
///
/// Pass [play] = false to render the settled state for rows rebuilt for
/// unrelated reasons (see [EnteredIdTracker]).
///
/// Not for content that is ready when a page is pushed: the route transition
/// is already its entrance, and fading it again makes it appear late.
class EntranceFade extends StatefulWidget {
  final Widget child;
  final Duration delay;
  final Duration duration;
  final Offset beginOffset;
  final bool play;

  const EntranceFade({
    super.key,
    required this.child,
    this.delay = Duration.zero,
    this.duration = AppMotion.normal,
    this.beginOffset = const Offset(0, 0.06),
    this.play = true,
  });

  @override
  State<EntranceFade> createState() => _EntranceFadeState();
}

class _EntranceFadeState extends State<EntranceFade>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fade;
  late final Animation<Offset> _slide;
  bool _started = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.duration);
    final curved = CurvedAnimation(
      parent: _controller,
      curve: AppMotion.entranceCurve,
    );
    _fade = curved;
    _slide = Tween<Offset>(
      begin: widget.beginOffset,
      end: Offset.zero,
    ).animate(curved);
    if (!widget.play) {
      _started = true;
      _controller.value = 1;
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final reducedMotion = MediaQuery.disableAnimationsOf(context);
    if (reducedMotion) {
      _started = true;
      if (_controller.value != 1) {
        _controller.stop();
        _controller.value = 1;
      }
      return;
    }
    if (!_started) {
      _started = true;
      _play();
    }
  }

  Future<void> _play() async {
    if (widget.delay > Duration.zero) {
      await Future<void>.delayed(widget.delay);
    }
    if (!mounted || MediaQuery.disableAnimationsOf(context)) return;
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fade,
      child: SlideTransition(position: _slide, child: widget.child),
    );
  }
}

/// Remembers which item ids already played their [EntranceFade], so rebuilds
/// (selection toggle, filter, theme change) don't replay it. Own one per screen
/// as a State field, not inside build():
///
/// ```dart
/// final _entered = EnteredIdTracker();
///
/// // in itemBuilder:
/// EntranceFade(
///   play: _entered.markAndCheckFirstTime(item.id),
///   delay: AppMotion.staggerFor(index),
///   child: ...,
/// )
/// ```
class EnteredIdTracker {
  final Set<String> _seen = <String>{};

  bool markAndCheckFirstTime(String id) {
    if (_seen.contains(id)) return false;
    _seen.add(id);
    return true;
  }
}

/// Subtle scale-down on press for primary actions, layered over the child's own
/// ink and tap handling.
///
/// Uses [Listener] so it never competes in the gesture arena. Pass the
/// condition that disables the child as [enabled]. Not for swipeable rows,
/// where it would misread drags as presses.
class PressableScale extends StatefulWidget {
  final Widget child;
  final bool enabled;
  final double scale;

  const PressableScale({
    super.key,
    required this.child,
    this.enabled = true,
    this.scale = 0.97,
  });

  @override
  State<PressableScale> createState() => _PressableScaleState();
}

class _PressableScaleState extends State<PressableScale> {
  bool _pressed = false;

  void _setPressed(bool value) {
    if (_pressed == value) return;
    setState(() => _pressed = value);
  }

  @override
  Widget build(BuildContext context) {
    final reducedMotion = MediaQuery.disableAnimationsOf(context);
    return Listener(
      behavior: HitTestBehavior.deferToChild,
      onPointerDown: widget.enabled ? (_) => _setPressed(true) : null,
      onPointerUp: widget.enabled ? (_) => _setPressed(false) : null,
      onPointerCancel: widget.enabled ? (_) => _setPressed(false) : null,
      child: AnimatedScale(
        scale: (!reducedMotion && _pressed && widget.enabled)
            ? widget.scale
            : 1.0,
        duration: AppMotion.resolve(context, AppMotion.fast),
        curve: AppMotion.pressCurve,
        child: widget.child,
      ),
    );
  }
}

/// Cross-fades between async states (loading/error/data). [stateKey] must
/// change when the kind of state changes, not on every data refresh.
class StateFade extends StatelessWidget {
  final Widget child;
  final String stateKey;
  final Duration duration;

  const StateFade({
    super.key,
    required this.child,
    required this.stateKey,
    this.duration = AppMotion.normal,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: AppMotion.resolve(context, duration),
      switchInCurve: AppMotion.entranceCurve,
      switchOutCurve: AppMotion.exitCurve,
      transitionBuilder: (child, animation) =>
          FadeTransition(opacity: animation, child: child),
      layoutBuilder: (currentChild, previousChildren) => Stack(
        alignment: Alignment.topCenter,
        children: [...previousChildren, ?currentChild],
      ),
      child: KeyedSubtree(key: ValueKey(stateKey), child: child),
    );
  }
}
