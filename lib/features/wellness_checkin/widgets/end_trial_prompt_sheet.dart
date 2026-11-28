import 'package:material_ui/material_ui.dart';

import '../../../app/theme/app_theme.dart';
import '../../../core/constants/ui_copy.dart';
import '../../../core/widgets/semantic_heading.dart';

enum EndTrialChoice { keepActive, endNow }

class EndTrialPromptSheet extends StatelessWidget {
  const EndTrialPromptSheet({super.key});

  static Future<EndTrialChoice?> show(BuildContext context) {
    return showModalBottomSheet<EndTrialChoice>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (context) => const EndTrialPromptSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SemanticHeading(
              child: Text(
                UiCopy.endTrialPromptTitle,
                style: textTheme.headlineSmall?.copyWith(
                  color: colorScheme.error,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              "You selected \"Felt Bad\". You may stop the trial now to "
              'mark this food for review, or keep the trial active if you '
              'wish to observe further.',
              style: textTheme.bodyLarge
                  ?.copyWith(color: colorScheme.onSurfaceVariant),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () =>
                    Navigator.of(context).pop(EndTrialChoice.keepActive),
                style: OutlinedButton.styleFrom(
                  foregroundColor: colorScheme.onSurface,
                  side: BorderSide(
                      color: colorScheme.outlineVariant.withValues(alpha: 0.6)),
                ),
                child: Text(UiCopy.keepTrialActiveCta),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () =>
                    Navigator.of(context).pop(EndTrialChoice.endNow),
                style: FilledButton.styleFrom(
                  backgroundColor: AppTheme.destructive,
                ),
                child: Text(UiCopy.endTrialNowCta),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
