import 'package:material_ui/material_ui.dart';
import 'package:reintro_log/app/theme/app_theme.dart';
import 'package:reintro_log/core/animation/motion.dart';
import 'package:reintro_log/core/l10n/domain_l10n.dart';
import 'package:reintro_log/domain/entities/food.dart';

/// Rounded badge for a food's status (Untested, Successful, Needs Review) that
/// animates when the status changes.
class StatusPill extends StatelessWidget {
  final FoodStatus status;

  const StatusPill({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final highContrast = MediaQuery.highContrastOf(context);
    final l10n = context.l10n;
    final label = localizedFoodStatus(status, l10n);
    final (tintColor, textColor) = switch (status) {
      FoodStatus.successful => (colorScheme.primary, colorScheme.primary),
      FoodStatus.needsReview => (
        AppTheme.warning,
        AppTheme.warningText(theme.brightness, highContrast: highContrast),
      ),
      FoodStatus.untested => (
        colorScheme.onSurfaceVariant,
        colorScheme.onSurfaceVariant,
      ),
    };
    final duration = AppMotion.resolve(context, AppMotion.fast);

    return Semantics(
      label: l10n.statusSemantics(label),
      excludeSemantics: true,
      child: AnimatedContainer(
        duration: duration,
        curve: Curves.easeOut,
        padding: const EdgeInsetsDirectional.symmetric(
          horizontal: 10,
          vertical: 5,
        ),
        decoration: BoxDecoration(
          color: tintColor.withValues(alpha: 0.16),
          borderRadius: BorderRadius.circular(999),
        ),
        child: AnimatedSwitcher(
          duration: duration,
          switchInCurve: Curves.easeOut,
          switchOutCurve: Curves.easeIn,
          transitionBuilder: (child, animation) => FadeTransition(
            opacity: animation,
            child: ScaleTransition(
              scale: Tween(begin: 0.9, end: 1.0).animate(animation),
              child: child,
            ),
          ),
          child: Text(
            label,
            key: ValueKey((status, l10n.localeName)),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.labelSmall?.copyWith(
              color: textColor,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),
    );
  }
}
