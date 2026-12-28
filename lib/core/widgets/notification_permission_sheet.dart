import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reintro_log/core/l10n/domain_l10n.dart';
import 'package:reintro_log/core/providers/notification_permission_provider.dart';
import 'package:reintro_log/core/providers/service_providers.dart';
import 'package:reintro_log/core/widgets/dialog_discard_guard.dart';
import 'package:reintro_log/core/widgets/empty_state.dart'
    show illustrationAssetPath;
import 'package:reintro_log/core/widgets/glass_card.dart';
import 'package:reintro_log/core/widgets/semantic_heading.dart';
import 'package:reintro_log/features/settings/application/settings_provider.dart';

enum NotificationPrimerChoice { enable, notNow }

/// Shows the in-app notification primer once (if neither seen nor already
/// prompted at the OS level and OS notifications are not already enabled),
/// checking `context.mounted` after every await.
///
/// Tapping "Not Now" sets only `hasSeenNotificationPrimer` so the native OS
/// permission dialog remains reachable from Settings.
Future<void> maybePrimeNotificationPermission(
  BuildContext context,
  WidgetRef ref,
) async {
  final settings = ref.read(settingsProvider).value;
  if (settings == null ||
      settings.hasSeenNotificationPrimer ||
      settings.hasRequestedNotificationPermission) {
    return;
  }

  final status = await ref
      .read(notificationServiceProvider)
      .checkPermissionStatus();
  if (!context.mounted) return;
  if (status.notificationsEnabled) {
    await ref
        .read(settingsProvider.notifier)
        .markNotificationPrompted(osPromptRequested: true);
    return;
  }

  final choice = await showNotificationPermissionPrimer(context);
  if (!context.mounted) return;
  if (choice == NotificationPrimerChoice.enable) {
    await ref.read(notificationServiceProvider).requestPermission();
    if (!context.mounted) return;
    ref.invalidate(notificationPermissionStatusProvider);
    await ref
        .read(settingsProvider.notifier)
        .markNotificationPrompted(osPromptRequested: true);
    return;
  }

  await ref.read(settingsProvider.notifier).setHasSeenNotificationPrimer(true);
}

Future<NotificationPrimerChoice> showNotificationPermissionPrimer(
  BuildContext context,
) async {
  final result = await showModalBottomSheet<NotificationPrimerChoice>(
    context: context,
    useRootNavigator: true,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    // Must stay true so barrier taps reach PopScope(canPop: false) and trigger
    // DialogDiscardGuardMixin's shake + hint banner instead of silently failing.
    isDismissible: true,
    enableDrag: false,
    builder: (context) => const _NotificationPrimerSheet(),
  );
  return result ?? NotificationPrimerChoice.notNow;
}

class _NotificationPrimerSheet extends StatefulWidget {
  const _NotificationPrimerSheet();

  @override
  State<_NotificationPrimerSheet> createState() =>
      _NotificationPrimerSheetState();
}

class _NotificationPrimerSheetState extends State<_NotificationPrimerSheet>
    with DialogDiscardGuardMixin<_NotificationPrimerSheet> {
  // Always blocks back and outside taps: the person must choose Enable or Not
  // Now.
  @override
  bool get hasUnsavedChanges => true;

  @override
  String get discardHintMessage => context.l10n.notifPrimerDiscardHint;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = context.l10n;
    final maxHeight = MediaQuery.sizeOf(context).height * 0.85;

    return buildDiscardGuard(
      dialog: SafeArea(
        child: Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(16, 8, 16, 16),
          child: ConstrainedBox(
            constraints: BoxConstraints(maxHeight: maxHeight),
            child: GlassCard(
              margin: EdgeInsets.zero,
              child: SingleChildScrollView(
                padding: const EdgeInsetsDirectional.fromSTEB(24, 28, 24, 24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 56,
                      height: 56,
                      decoration: BoxDecoration(
                        color: colorScheme.primary.withValues(alpha: 0.12),
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: ExcludeSemantics(
                          child: SvgPicture.asset(
                            illustrationAssetPath(context, 'notification_bell'),
                            width: 32,
                            height: 32,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    SemanticHeading(
                      child: Text(
                        l10n.notifPrimerTitle,
                        style: textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    discardHintBanner,
                    const SizedBox(height: 12),
                    Text(
                      l10n.notifPrimerBody,
                      style: textTheme.bodyMedium?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton(
                        style: FilledButton.styleFrom(
                          minimumSize: const Size(64, 52),
                        ),
                        onPressed: () =>
                            Navigator.of(context)
                                .pop(NotificationPrimerChoice.enable),
                        child: Text(
                          l10n.notifPrimerEnableCta,
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    SizedBox(
                      width: double.infinity,
                      child: TextButton(
                        style: TextButton.styleFrom(
                          minimumSize: const Size(64, 48),
                        ),
                        onPressed: () =>
                            Navigator.of(context)
                                .pop(NotificationPrimerChoice.notNow),
                        child: Text(
                          l10n.notifPrimerNotNowCta,
                          textAlign: TextAlign.center,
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
