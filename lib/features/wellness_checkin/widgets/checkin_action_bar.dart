import 'package:material_ui/material_ui.dart';

import '../../../core/animation/motion.dart';
import '../../../core/constants/ui_copy.dart';

/// Cancel / Save row for the check-in form.
///
/// The global button themes are 56dp CTAs, so in a 50/50 [Row] "Save Check-In"
/// wraps at the hyphen and the button grows taller than its sibling. Larger
/// text scales hit the same wall, so the fix is structural:
///
///  * Save gets more width than Cancel (3:2).
///  * Labels use a slightly smaller local style and never wrap side by side.
///  * Both labels are measured with the real style and text scaler; if either
///    wouldn't fit, the actions stack vertically (Save on top), so a label is
///    never wrapped, clipped or shrunk.
class CheckInActionBar extends StatelessWidget {
  const CheckInActionBar({
    super.key,
    required this.onCancel,
    required this.onSave,
    required this.saving,
    this.cancelLabel = UiCopy.cancelCta,
    this.saveLabel = UiCopy.checkInSaveCta,
  });

  final VoidCallback? onCancel;
  final VoidCallback? onSave;

  /// While true, Save shows a spinner (same footprint, no layout jump) and both
  /// buttons are inert.
  final bool saving;
  final String cancelLabel;
  final String saveLabel;

  static const double _gap = 12;
  static const double _horizontalPadding = 16;
  static const double _verticalPadding = 12;
  static const int _cancelFlex = 2;
  static const int _saveFlex = 3;
  static const TextStyle _labelStyle =
      TextStyle(fontSize: 16, fontWeight: FontWeight.w700);

  @override
  Widget build(BuildContext context) {
    // No color here: the label must inherit the button's themed foreground;
    // copying labelLarge's color would turn Save's label dark on green.
    final base = Theme.of(context).textTheme.labelLarge;
    final style = _labelStyle.copyWith(
      fontFamily: base?.fontFamily,
      fontFamilyFallback: base?.fontFamilyFallback,
      letterSpacing: base?.letterSpacing,
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        final sideBySide =
            _fitsSideBySide(context, constraints.maxWidth, style);
        final cancel = _buildCancel(style, wrap: !sideBySide);
        final save = _buildSave(context, style, wrap: !sideBySide);

        if (sideBySide) {
          return Row(
            children: [
              Expanded(flex: _cancelFlex, child: cancel),
              const SizedBox(width: _gap),
              Expanded(flex: _saveFlex, child: save),
            ],
          );
        }
        // Primary action first: closest to the thumb and first in screen-reader
        // order.
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [save, const SizedBox(height: _gap), cancel],
        );
      },
    );
  }

  bool _fitsSideBySide(BuildContext context, double maxWidth, TextStyle style) {
    if (!maxWidth.isFinite) return true;
    final available = maxWidth - _gap;
    final cancelWidth = available * _cancelFlex / (_cancelFlex + _saveFlex);
    final saveWidth = available * _saveFlex / (_cancelFlex + _saveFlex);
    const chrome = _horizontalPadding * 2;

    final scaler = MediaQuery.textScalerOf(context);
    final direction = Directionality.of(context);
    double measure(String text) {
      final painter = TextPainter(
        text: TextSpan(text: text, style: style),
        textDirection: direction,
        textScaler: scaler,
        maxLines: 1,
      )..layout();
      final width = painter.width;
      painter.dispose();
      return width;
    }

    return measure(cancelLabel) + chrome <= cancelWidth &&
        measure(saveLabel) + chrome <= saveWidth;
  }

  static const ButtonStyle _buttonStyle = ButtonStyle(
    padding: WidgetStatePropertyAll(
      EdgeInsets.symmetric(
        horizontal: _horizontalPadding,
        vertical: _verticalPadding,
      ),
    ),
  );

  Widget _label(String text, TextStyle style, {required bool wrap}) => Text(
        text,
        style: style,
        textAlign: TextAlign.center,
        // Side by side is guaranteed single-line (measured); stacked may wrap
        // only as a last resort at extreme text scales.
        maxLines: wrap ? 2 : 1,
        softWrap: wrap,
        overflow: TextOverflow.ellipsis,
      );

  Widget _buildCancel(TextStyle style, {required bool wrap}) {
    return PressableScale(
      enabled: !saving,
      child: OutlinedButton(
        style: _buttonStyle,
        onPressed: saving ? null : onCancel,
        child: _label(cancelLabel, style, wrap: wrap),
      ),
    );
  }

  Widget _buildSave(BuildContext context, TextStyle style,
      {required bool wrap}) {
    final colorScheme = Theme.of(context).colorScheme;
    return PressableScale(
      enabled: onSave != null && !saving,
      child: FilledButton(
        style: _buttonStyle,
        onPressed: saving ? null : onSave,
        child: saving
            // A spinner needs a label, or the disabled button is announced with
            // no name.
            ? Semantics(
                label: 'Saving',
                child: ExcludeSemantics(
                  child: SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2.5,
                      valueColor: AlwaysStoppedAnimation(colorScheme.onPrimary),
                    ),
                  ),
                ),
              )
            : _label(saveLabel, style, wrap: wrap),
      ),
    );
  }
}
