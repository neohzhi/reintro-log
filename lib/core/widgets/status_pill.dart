import 'package:material_ui/material_ui.dart';

import 'package:reintro_log/app/theme/app_theme.dart';
import 'package:reintro_log/domain/entities/food.dart';
import 'package:reintro_log/core/animation/motion.dart';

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
    final (label, tintColor, textColor) = switch (status) {
      FoodStatus.successful => (
        'Successful',
        colorScheme.primary,
        colorScheme.primary,
      ),
      FoodStatus.needsReview => (
        'Needs Review',
        AppTheme.warning,
        AppTheme.warningText(theme.brightness, highContrast: highContrast),
      ),
      FoodStatus.untested => (
        'Untested',
        colorScheme.onSurfaceVariant,
        colorScheme.onSurfaceVariant,
      ),
    };
    final duration = AppMotion.resolve(context, AppMotion.fast);

    return Semantics(
      label: 'Status: $label',
      excludeSemantics: true,
      child: AnimatedContainer(
        duration: duration,
        curve: Curves.easeOut,
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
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
            key: ValueKey(status),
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
