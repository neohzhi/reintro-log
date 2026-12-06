import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../constants/ui_copy.dart';
import 'dialog_discard_guard.dart';
import 'empty_state.dart' show illustrationAssetPath;
import 'glass_card.dart';

enum NotificationPrimerChoice { enable, notNow }

Future<NotificationPrimerChoice> showNotificationPermissionPrimer(
  BuildContext context,
) async {
  final result = await showModalBottomSheet<NotificationPrimerChoice>(
    context: context,
    useRootNavigator: true,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    isDismissible: false,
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
  String get discardHintMessage => 'Tap Enable or Not Now to continue.';

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return buildDiscardGuard(
      dialog: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
          child: GlassCard(
            margin: EdgeInsets.zero,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 28, 24, 24),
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
                      child: SvgPicture.asset(
                        illustrationAssetPath(context, 'notification_bell'),
                        width: 32,
                        height: 32,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    UiCopy.notificationPrimerTitle,
                    style: textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  discardHintBanner,
                  const SizedBox(height: 12),
                  Text(
                    UiCopy.notificationPrimerBody,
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
                      child: const Text(
                        UiCopy.notificationPrimerEnableCta,
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    width: double.infinity,
                    child: TextButton(
                      style: TextButton.styleFrom(
                        minimumSize: const Size(64, 44),
                      ),
                      onPressed: () =>
                          Navigator.of(context)
                              .pop(NotificationPrimerChoice.notNow),
                      child: const Text(
                        UiCopy.notificationPrimerNotNowCta,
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
    );
  }
}
