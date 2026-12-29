import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reintro_log/core/animation/motion.dart';
import 'package:reintro_log/core/l10n/domain_l10n.dart';
import 'package:reintro_log/core/l10n/locale_controller.dart';
import 'package:reintro_log/core/l10n/locale_engine.dart';
import 'package:reintro_log/core/utils/a11y_announce.dart';
import 'package:reintro_log/core/widgets/glass_card.dart';
import 'package:reintro_log/features/trial_workflow/application/trial_workflow_provider.dart';

/// Calm inline expandable accordion card for selecting the app language.
///
/// Designed specifically for `reintro_log`'s journal aesthetic:
/// - No modal popup or route transition.
/// - Reuses [GlassCard] and `Theme.of(context)` tokens exclusively.
/// - Zero hardcoded colors and zero country flags.
/// - Displays **System default** (with resolved OS language) plus all 5
///   canonical locales in their native endonyms.
class LanguageAccordionCard extends ConsumerStatefulWidget {
  const LanguageAccordionCard({super.key, this.margin});

  final EdgeInsetsGeometry? margin;

  @override
  ConsumerState<LanguageAccordionCard> createState() =>
      _LanguageAccordionCardState();
}

class _LanguageAccordionCardState extends ConsumerState<LanguageAccordionCard> {
  bool _expanded = false;

  void _toggle() {
    HapticFeedback.selectionClick();
    setState(() => _expanded = !_expanded);
  }

  Future<void> _select(Locale? locale) async {
    final controller = ref.read(localeControllerProvider);
    final previousResolved = controller.resolvedLocale;
    unawaited(HapticFeedback.selectionClick());
    setState(() => _expanded = false);

    await controller.setLocale(locale);
    if (!mounted) return;

    final newResolved = controller.resolvedLocale;
    final newL10n = lookupSafeAppLocalizations(newResolved);
    final newLabel = locale == null
        ? newL10n.languageSystemDefault
        : localeEndonym(newResolved);
    announce(context, newL10n.languageChangedAnnouncement(newLabel));

    if (previousResolved != newResolved) {
      try {
        await ref
            .read(trialWorkflowProvider.notifier)
            .rescheduleActiveTrialNotifications();
      } catch (_) {
        // Notification refresh is best-effort and must never fail selection.
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final textTheme = theme.textTheme;
    final l10n = context.l10n;
    final controller = ref.watch(localeControllerProvider);
    final duration = AppMotion.resolve(context, AppMotion.normal);

    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final override = controller.overrideLocale;
        final resolved = controller.resolvedLocale;
        final systemResolved = controller.resolvedSystemLocale;
        final activeEndonym = localeEndonym(resolved);

        return GlassCard(
          margin:
              widget.margin ??
              const EdgeInsetsDirectional.symmetric(horizontal: 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Semantics(
                button: true,
                expanded: _expanded,
                label: l10n.languageAccordionSemantics(activeEndonym),
                onTap: _toggle,
                child: ExcludeSemantics(
                  child: InkWell(
                    onTap: _toggle,
                    child: Padding(
                      padding: const EdgeInsetsDirectional.symmetric(
                        horizontal: 20,
                        vertical: 14,
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.language_outlined,
                            color: colorScheme.primary,
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Text(
                              l10n.settingsLanguageTitle,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w600,
                                color: colorScheme.onSurface,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Flexible(
                            child: Container(
                              padding: const EdgeInsetsDirectional.symmetric(
                                horizontal: 10,
                                vertical: 5,
                              ),
                              decoration: BoxDecoration(
                                color: colorScheme.primary.withValues(
                                  alpha: 0.12,
                                ),
                                borderRadius: BorderRadius.circular(999),
                              ),
                              child: Text(
                                activeEndonym,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: textTheme.labelMedium?.copyWith(
                                  color: colorScheme.primary,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          AnimatedRotation(
                            turns: _expanded ? 0.5 : 0.0,
                            duration: duration,
                            curve: AppMotion.entranceCurve,
                            child: Icon(
                              Icons.expand_more,
                              color: colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              AnimatedSize(
                duration: duration,
                curve: AppMotion.entranceCurve,
                alignment: AlignmentDirectional.topCenter,
                child: _expanded
                    ? AnimatedOpacity(
                        opacity: _expanded ? 1.0 : 0.0,
                        duration: duration,
                        curve: AppMotion.entranceCurve,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            _AccordionDivider(colorScheme: colorScheme),
                            _LanguageOptionRow(
                              title: l10n.languageSystemDefault,
                              subtitle: l10n.languageSystemDefaultSubtitle(
                                localeEndonym(systemResolved),
                              ),
                              selected: override == null,
                              onTap: () => unawaited(_select(null)),
                            ),
                            _AccordionDivider(colorScheme: colorScheme),
                            for (
                              var i = 0;
                              i < kSupportedLocales.length;
                              i++
                            ) ...[
                              if (i > 0)
                                _AccordionDivider(colorScheme: colorScheme),
                              _LanguageOptionRow(
                                title: localeEndonym(kSupportedLocales[i]),
                                selected:
                                    override?.toLanguageTag() ==
                                    kSupportedLocales[i].toLanguageTag(),
                                onTap: () =>
                                    unawaited(_select(kSupportedLocales[i])),
                              ),
                            ],
                          ],
                        ),
                      )
                    : const SizedBox(width: double.infinity),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _AccordionDivider extends StatelessWidget {
  const _AccordionDivider({required this.colorScheme});

  final ColorScheme colorScheme;

  @override
  Widget build(BuildContext context) {
    return Divider(
      height: 1,
      thickness: 1,
      indent: 20,
      endIndent: 20,
      color: colorScheme.outlineVariant.withValues(alpha: 0.4),
    );
  }
}

class _LanguageOptionRow extends StatelessWidget {
  const _LanguageOptionRow({
    required this.title,
    this.subtitle,
    required this.selected,
    required this.onTap,
  });

  final String title;
  final String? subtitle;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final textTheme = theme.textTheme;
    final l10n = context.l10n;

    return Semantics(
      inMutuallyExclusiveGroup: true,
      selected: selected,
      button: true,
      onTap: onTap,
      label: subtitle == null
          ? title
          : l10n.languageOptionWithSubtitleSemantics(title, subtitle!),
      child: ExcludeSemantics(
        child: Material(
          color: selected
              ? colorScheme.primary.withValues(alpha: 0.08)
              : colorScheme.surface.withValues(alpha: 0),
          child: InkWell(
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsetsDirectional.symmetric(
                horizontal: 20,
                vertical: 13,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: textTheme.bodyLarge?.copyWith(
                            fontWeight: selected
                                ? FontWeight.w700
                                : FontWeight.w500,
                            color: selected
                                ? colorScheme.primary
                                : colorScheme.onSurface,
                          ),
                        ),
                        if (subtitle != null) ...[
                          const SizedBox(height: 2),
                          Text(
                            subtitle!,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: textTheme.bodySmall?.copyWith(
                              color: colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Icon(
                    selected
                        ? Icons.check_circle_rounded
                        : Icons.radio_button_unchecked,
                    size: 22,
                    color: selected ? colorScheme.primary : colorScheme.outline,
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
