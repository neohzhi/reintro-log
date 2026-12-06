import 'package:material_ui/material_ui.dart';

import '../../../app/theme/app_theme.dart';
import '../../../core/animation/motion.dart';

class MoodOptionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool selected;
  final Color? selectedColor;
  final Color? selectedLabelColor;
  final VoidCallback onTap;

  const MoodOptionButton({
    super.key,
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
    this.selectedColor,
    this.selectedLabelColor,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final activeColor = selectedColor ?? colorScheme.primary;
    final activeLabelColor = selectedLabelColor ?? activeColor;
    final reducedMotion = MediaQuery.disableAnimationsOf(context);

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
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(AppTheme.radiusCard),
            child: AnimatedContainer(
              duration: reducedMotion
                  ? Duration.zero
                  : const Duration(milliseconds: 150),
              padding: const EdgeInsets.symmetric(vertical: 20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(AppTheme.radiusCard),
                color: selected
                    ? activeColor.withValues(alpha: 0.15)
                    : colorScheme.surfaceContainerHighest,
                border: Border.all(
                  color: selected ? activeColor : Colors.transparent,
                  width: 2,
                ),
              ),
              child: Column(
                children: [
                  AnimatedScale(
                    scale: selected ? 1.08 : 1.0,
                    duration: reducedMotion
                        ? Duration.zero
                        : const Duration(milliseconds: 150),
                    curve: Curves.easeOut,
                    child: Icon(
                      icon,
                      size: 32,
                      color: selected ? activeColor : null,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    label,
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: selected
                          ? FontWeight.bold
                          : FontWeight.normal,
                      color: selected ? activeLabelColor : null,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
