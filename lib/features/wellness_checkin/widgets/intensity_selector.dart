import 'package:material_ui/material_ui.dart';

/// Non-clinical 1–5 labels (see ui_copy.dart's forbidden words): how strongly
/// something was felt, not a pain scale.
const List<String> _intensityLabels = [
  'Mild',
  'Slight',
  'Moderate',
  'Strong',
  'Intense',
];

/// Five selectable levels for rating how intense a check-in's observations
/// were. Optional: tapping the selected level clears it.
///
/// A [Wrap] rather than a fixed [Row] so it reflows at large text sizes, where
/// five labeled pills don't fit one line.
class IntensitySelector extends StatelessWidget {
  final int? value;
  final ValueChanged<int?> onChanged;

  const IntensitySelector({
    super.key,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      container: true,
      label:
          'Intensity, optional'
          '${value == null ? '' : ', currently ${_intensityLabels[value! - 1]}'}',
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          for (var level = 1; level <= 5; level++)
            _IntensityPill(
              level: level,
              label: _intensityLabels[level - 1],
              selected: value == level,
              onTap: () => onChanged(value == level ? null : level),
            ),
        ],
      ),
    );
  }
}

class _IntensityPill extends StatelessWidget {
  final int level;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _IntensityPill({
    required this.level,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final unselectedBackground = Color.alphaBlend(
      colorScheme.primary.withValues(alpha: 0.06),
      colorScheme.surface.withValues(alpha: 0.6),
    );

    return Semantics(
      button: true,
      inMutuallyExclusiveGroup: true,
      selected: selected,
      label: '$label, intensity $level of 5',
      onTap: onTap,
      child: ExcludeSemantics(
        child: Material(
          color: selected ? colorScheme.primaryContainer : unselectedBackground,
          shape: StadiumBorder(
            side: BorderSide(
              color: selected
                  ? colorScheme.primary.withValues(alpha: 0.45)
                  : colorScheme.outlineVariant,
              width: selected ? 1.2 : 1,
            ),
          ),
          child: InkWell(
            onTap: onTap,
            customBorder: const StadiumBorder(),
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 48),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      // 20dp at 1x; scales with text so the digit stays inside
                      // its circle.
                      width: MediaQuery.textScalerOf(context).scale(20),
                      height: MediaQuery.textScalerOf(context).scale(20),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: selected
                            ? colorScheme.primary
                            : colorScheme.onSurfaceVariant.withValues(
                                alpha: 0.15,
                              ),
                      ),
                      child: Text(
                        '$level',
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: selected
                              ? colorScheme.onPrimary
                              : colorScheme.onSurfaceVariant,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      label,
                      style: Theme.of(context).textTheme.labelLarge?.copyWith(
                        color: selected
                            ? colorScheme.onPrimaryContainer
                            : colorScheme.onSurface,
                        fontWeight: selected
                            ? FontWeight.w700
                            : FontWeight.w600,
                      ),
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
