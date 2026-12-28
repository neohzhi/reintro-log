import 'package:material_ui/material_ui.dart';
import 'package:reintro_log/core/l10n/domain_l10n.dart';

/// Five selectable levels for rating how intense a check-in's observations
/// were. Optional: tapping the selected level clears it.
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
    final l10n = context.l10n;
    final containerLabel = value == null
        ? l10n.intensitySemanticsUnset
        : l10n.intensitySemanticsSet(localizedIntensityLabel(value!, l10n));

    return Semantics(
      container: true,
      label: containerLabel,
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          for (var level = 1; level <= 5; level++)
            _IntensityPill(
              level: level,
              label: localizedIntensityLabel(level, l10n),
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
      label: context.l10n.intensityPillSemantics(label, level),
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
                padding: const EdgeInsetsDirectional.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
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
                    Flexible(
                      child: Text(
                        label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.labelLarge?.copyWith(
                          color: selected
                              ? colorScheme.onPrimaryContainer
                              : colorScheme.onSurface,
                          fontWeight: selected
                              ? FontWeight.w700
                              : FontWeight.w600,
                        ),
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
