import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import 'package:reintro_log/core/utils/a11y_announce.dart';
import 'package:reintro_log/core/widgets/dialog_dismiss_feedback.dart';

/// Everything a dialog needs to block accidental dismissal and say "no" out
/// loud: shake, haptic, timed inline hint and the [PopScope]/[Shake] wiring,
/// kept in one place.
///
/// In the dialog's `State`:
/// 1. `with DialogDiscardGuardMixin<ItsWidgetType>`
/// 2. implement [hasUnsavedChanges]
/// 3. implement [discardHintMessage]
/// 4. wrap the `AlertDialog` in [buildDiscardGuard]
/// 5. place [discardHintBanner] under the title
///
/// Call `super.dispose()` last in the dialog's own `dispose()`.
mixin DialogDiscardGuardMixin<T extends StatefulWidget> on State<T> {
  final ShakeController _shakeController = ShakeController();
  bool _showDiscardHint = false;
  Timer? _discardHintTimer;

  /// True once there's input a stray tap or back press could discard. While
  /// true, those gestures are swallowed; otherwise the dialog closes on the
  /// first one.
  bool get hasUnsavedChanges;

  /// True while an async save/delete is in flight so dismissal is silently
  /// blocked without flashing a discard warning.
  bool get isBusy => false;

  /// Hint shown under the title when a dismissal is blocked, e.g. "Tap Cancel
  /// to discard this food."
  String get discardHintMessage;

  @override
  void dispose() {
    _discardHintTimer?.cancel();
    _shakeController.dispose();
    super.dispose();
  }

  /// Shakes the dialog and shows an inline hint; a SnackBar would render behind
  /// the dialog's barrier.
  void _handleBlockedPop() {
    if (isBusy) return;
    HapticFeedback.lightImpact();
    if (!MediaQuery.disableAnimationsOf(context)) {
      _shakeController.shake();
    }
    announce(context, discardHintMessage);
    _discardHintTimer?.cancel();
    setState(() => _showDiscardHint = true);
    _discardHintTimer = Timer(const Duration(seconds: 4), () {
      if (mounted) setState(() => _showDiscardHint = false);
    });
  }

  /// Wraps [dialog] (the `AlertDialog`) with the `PopScope` + `Shake` that
  /// guard against dismissal while [hasUnsavedChanges] or [isBusy].
  Widget buildDiscardGuard({required Widget dialog}) {
    return PopScope(
      canPop: !hasUnsavedChanges && !isBusy,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;
        // Blocked: explain why instead of leaving a silent no-op.
        _handleBlockedPop();
      },
      child: Shake(controller: _shakeController, child: dialog),
    );
  }

  /// Inline warning to place under the dialog title's heading, in the same
  /// `Column`.
  Widget get discardHintBanner =>
      DiscardHintBanner(message: discardHintMessage, visible: _showDiscardHint);
}
