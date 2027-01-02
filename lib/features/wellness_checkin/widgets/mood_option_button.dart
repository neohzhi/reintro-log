import 'package:material_ui/material_ui.dart';

import 'package:reintro_log/app/theme/app_theme.dart';
import 'package:reintro_log/core/animation/motion.dart';

class MoodOptionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool selected;
  final Color? selectedColor;
  final Color? selectedLabelColor;
  final VoidCallback onTap;
  final bool compactHorizontal;

  const MoodOptionButton({
    super.key,
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
    this.selectedColor,
    this.selectedLabelColor,
    this.compactHorizontal = false,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final activeColor = selectedColor ?? colorScheme.primary;
    final activeLabelColor = selectedLabelColor ?? activeColor;
    final reducedMotion = MediaQuery.disableAnimationsOf(context);
    final labelStyle = Theme.of(context).textTheme.titleSmall?.copyWith(
      fontWeight: selected ? FontWeight.bold : FontWeight.normal,
      color: selected ? activeLabelColor : null,
    );
    final iconWidget = AnimatedScale(
      scale: selected ? 1.08 : 1.0,
      duration: reducedMotion
          ? Duration.zero
          : const Duration(milliseconds: 150),
      curve: Curves.easeOut,
      child: Icon(
        icon,
        size: compactHorizontal ? 28 : 32,
        color: selected ? activeColor : null,
      ),
    );

    return Semantics(
      button: true,
      selected: selected,
      label: label,
      // Restate the tap here: excluding the InkWell's semantics (to avoid a
      // duplicate label) also removes its tap action, and `button: true` only
      // sets the role. Without it, double-tap-to-activate does nothing for
      // TalkBack/VoiceOver.
      onTap: onTap,
      child: ExcludeSemantics(
        child: PressableScale(
          child: Material(
            color: selected
                ? activeColor.withValues(alpha: 0.15)
                : colorScheme.surfaceContainerHighest,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppTheme.radiusCard),
              side: BorderSide(
                color: selected ? activeColor : Colors.transparent,
                width: 2,
              ),
            ),
            child: InkWell(
              onTap: onTap,
              borderRadius: BorderRadius.circular(AppTheme.radiusCard),
              child: compactHorizontal
                  ? ConstrainedBox(
                      constraints: const BoxConstraints(minHeight: 56),
                      child: Padding(
                        padding: const EdgeInsetsDirectional.symmetric(
                          horizontal: 16,
                          vertical: 14,
                        ),
                        child: Row(
                          children: [
                            iconWidget,
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                label,
                                style: labelStyle,
                                textAlign: TextAlign.start,
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                  : Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 20,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          iconWidget,
                          const SizedBox(height: 8),
                          Text(
                            label,
                            style: labelStyle,
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
            ),
          ),
        ),
      ),
    );
  }
}
