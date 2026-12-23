import 'dart:async';

import 'package:material_ui/material_ui.dart';

/// Developer-mode gesture: tap [label] 7 times.
///
/// Lives on About's version number, since Settings' version label sits under
/// this widget's countdown SnackBar.
class VersionTapUnlock extends StatefulWidget {
  final String label;
  final TextStyle? style;
  final VoidCallback onUnlock;

  const VersionTapUnlock({
    super.key,
    required this.label,
    required this.onUnlock,
    this.style,
  });

  @override
  State<VersionTapUnlock> createState() => _VersionTapUnlockState();
}

class _VersionTapUnlockState extends State<VersionTapUnlock> {
  static const _requiredTaps = 7;
  // Taps must land close together, or occasional scrolling past would add up to
  // seven; a long gap restarts the count.
  static const _tapTimeout = Duration(seconds: 2);
  // Hints only start after a few taps, so a normal tap doesn't advertise dev
  // mode.
  static const _hintFromTap = 4;

  int _tapCount = 0;
  Timer? _resetTimer;

  @override
  void dispose() {
    _resetTimer?.cancel();
    super.dispose();
  }

  void _handleTap() {
    _resetTimer?.cancel();
    _tapCount++;

    if (_tapCount >= _requiredTaps) {
      _tapCount = 0;
      widget.onUnlock();
      return;
    }

    _resetTimer = Timer(_tapTimeout, () => _tapCount = 0);

    if (_tapCount >= _hintFromTap) {
      final remaining = _requiredTaps - _tapCount;
      final reducedMotion = MediaQuery.disableAnimationsOf(context);
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(
          SnackBar(
            duration: const Duration(milliseconds: 700),
            content: Text(
              remaining == 1
                  ? 'One more tap to toggle Developer Mode.'
                  : '$remaining more taps to toggle Developer Mode.',
            ),
          ),
          snackBarAnimationStyle: reducedMotion
              ? AnimationStyle.noAnimation
              : null,
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      // Hidden gesture, not an action to expose to screen reader users.
      excludeFromSemantics: true,
      onTap: _handleTap,
      child: Text(widget.label, style: widget.style),
    );
  }
}
