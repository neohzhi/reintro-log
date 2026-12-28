import 'package:material_ui/material_ui.dart';
import 'package:reintro_log/core/animation/motion.dart';
import 'package:reintro_log/core/l10n/domain_l10n.dart';
import 'package:reintro_log/core/widgets/button_spinner.dart';

/// Cancel / Save row for the check-in form.
///
/// Measures both localized labels with the real style and text scaler; if
/// either wouldn't fit side by side, the actions stack vertically (Save on top).
class CheckInActionBar extends StatelessWidget {
  const CheckInActionBar({
    super.key,
    required this.onCancel,
    required this.onSave,
    required this.saving,
    this.cancelLabel,
    this.saveLabel,
  });

  final VoidCallback? onCancel;
  final VoidCallback? onSave;

  /// While true, Save shows a spinner (same footprint, no layout jump) and both
  /// buttons are inert.
  final bool saving;
  final String? cancelLabel;
  final String? saveLabel;

  static const double _gap = 12;
  static const double _horizontalPadding = 16;
  static const double _verticalPadding = 12;
  static const int _cancelFlex = 2;
  static const int _saveFlex = 3;
  static const TextStyle _labelStyle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w700,
  );

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final resolvedCancel = cancelLabel ?? l10n.commonCancel;
    final resolvedSave = saveLabel ?? l10n.checkInSaveCta;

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
        final sideBySide = _fitsSideBySide(
          context,
          constraints.maxWidth,
          style,
          resolvedCancel,
          resolvedSave,
        );
        final cancel = _buildCancel(resolvedCancel, style, wrap: !sideBySide);
        final save = _buildSave(
          context,
          resolvedSave,
          style,
          wrap: !sideBySide,
        );

        if (sideBySide) {
          return Row(
            children: [
              Expanded(flex: _cancelFlex, child: cancel),
              const SizedBox(width: _gap),
              Expanded(flex: _saveFlex, child: save),
            ],
          );
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            save,
            const SizedBox(height: _gap),
            cancel,
          ],
        );
      },
    );
  }

  bool _fitsSideBySide(
    BuildContext context,
    double maxWidth,
    TextStyle style,
    String cancelText,
    String saveText,
  ) {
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

    return measure(cancelText) + chrome <= cancelWidth &&
        measure(saveText) + chrome <= saveWidth;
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
    maxLines: wrap ? 2 : 1,
    softWrap: wrap,
    overflow: TextOverflow.ellipsis,
  );

  Widget _buildCancel(String label, TextStyle style, {required bool wrap}) {
    return PressableScale(
      enabled: !saving,
      child: OutlinedButton(
        style: _buttonStyle,
        onPressed: saving ? null : onCancel,
        child: _label(label, style, wrap: wrap),
      ),
    );
  }

  Widget _buildSave(
    BuildContext context,
    String label,
    TextStyle style, {
    required bool wrap,
  }) {
    return PressableScale(
      enabled: onSave != null && !saving,
      child: FilledButton(
        style: _buttonStyle,
        onPressed: saving ? null : onSave,
        child: saving
            ? ButtonSpinner(
                semanticLabel: context.l10n.commonSaving,
                size: 20,
                strokeWidth: 2.5,
              )
            : _label(label, style, wrap: wrap),
      ),
    );
  }
}
