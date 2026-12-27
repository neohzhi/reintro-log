import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:reintro_log/core/animation/motion.dart';
import 'package:reintro_log/core/widgets/semantic_heading.dart';

/// Resolves a base illustration name (e.g. 'empty_vault') to its light or dark
/// asset under assets/illustrations/.
String illustrationAssetPath(BuildContext context, String base) {
  final isDark = Theme.of(context).brightness == Brightness.dark;
  return 'assets/illustrations/$base${isDark ? '_dark' : ''}.svg';
}

class IllustratedIcon extends StatelessWidget {
  final IconData icon;
  final double size;

  /// Overrides the badge tint (default: primary green). ErrorStateView passes
  /// the error color so failures read differently from empty states.
  final Color? color;

  const IllustratedIcon({
    super.key,
    required this.icon,
    this.size = 96,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final outer = color == null
        ? colorScheme.primaryContainer.withValues(alpha: 0.4)
        : Color.alphaBlend(color!.withValues(alpha: 0.18), colorScheme.surface);
    final inner = color == null
        ? colorScheme.primaryContainer.withValues(alpha: 0.7)
        : Color.alphaBlend(color!.withValues(alpha: 0.30), colorScheme.surface);
    final iconColor = color ?? colorScheme.primary;

    return Semantics(
      // Decorative only
      excludeSemantics: true,
      child: SizedBox(
        width: size,
        height: size,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Container(
              width: size,
              height: size,
              decoration: BoxDecoration(shape: BoxShape.circle, color: outer),
            ),
            Container(
              width: size * 0.72,
              height: size * 0.72,
              decoration: BoxDecoration(shape: BoxShape.circle, color: inner),
            ),
            Icon(icon, size: size * 0.42, color: iconColor),
          ],
        ),
      ),
    );
  }
}

class InlineEmptyState extends StatelessWidget {
  final IconData icon;
  final String label;

  const InlineEmptyState({super.key, required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          IllustratedIcon(icon: icon, size: 44),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              label,
              style: Theme.of(context).textTheme.bodyMedium
                  ?.copyWith(color: colorScheme.onSurfaceVariant),
            ),
          ),
        ],
      ),
    );
  }
}

class EmptyStateView extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? body;
  final String? ctaLabel;
  final VoidCallback? onCta;

  /// Base name of a hero illustration under assets/illustrations/ (e.g.
  /// 'empty_vault') shown instead of [IllustratedIcon]; light/dark variants
  /// resolve via [illustrationAssetPath]. Null falls back to the icon badge.
  final String? illustrationAsset;

  const EmptyStateView({
    super.key,
    required this.icon,
    required this.title,
    this.body,
    this.ctaLabel,
    this.onCta,
    this.illustrationAsset,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
          child: ConstrainedBox(
            constraints: constraints.maxHeight.isFinite
                ? BoxConstraints(
                    minHeight: (constraints.maxHeight - 48).clamp(
                      0,
                      double.infinity,
                    ),
                  )
                : const BoxConstraints(),
            child: Center(
              child: EntranceFade(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    illustrationAsset != null
                        ? Semantics(
                            excludeSemantics: true,
                            child: SvgPicture.asset(
                              illustrationAssetPath(
                                context,
                                illustrationAsset!,
                              ),
                              width: 160,
                              height: 160,
                            ),
                          )
                        : IllustratedIcon(icon: icon),
                    const SizedBox(height: 24),
                    SemanticHeading(
                      child: Text(
                        title,
                        style: textTheme.headlineSmall,
                        textAlign: TextAlign.center,
                      ),
                    ),
                    if (body != null) ...[
                      const SizedBox(height: 12),
                      Text(
                        body!,
                        style: textTheme.bodyLarge,
                        textAlign: TextAlign.center,
                      ),
                    ],
                    if (ctaLabel != null && onCta != null) ...[
                      const SizedBox(height: 32),
                      PressableScale(
                        child: SizedBox(
                          width: double.infinity,
                          child: FilledButton(
                            onPressed: onCta,
                            child: Text(ctaLabel!, textAlign: TextAlign.center),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
