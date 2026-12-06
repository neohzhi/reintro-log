import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../core/animation/motion.dart';
import '../../../core/widgets/empty_state.dart' show illustrationAssetPath;
import '../../../core/widgets/glass_card.dart';
import '../../../core/widgets/semantic_heading.dart';

class TrialCompleteCard extends StatelessWidget {
  final VoidCallback onMarkSuccessful;
  final VoidCallback onNeedsReview;

  const TrialCompleteCard({
    super.key,
    required this.onMarkSuccessful,
    required this.onNeedsReview,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return GlassCard(
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Semantics(
              excludeSemantics: true,
              child: SvgPicture.asset(
                illustrationAssetPath(context, 'trial_complete'),
                width: 120,
                height: 120,
              ),
            ),
            const SizedBox(height: 16),
            SemanticHeading(
              child: Text(
                'Food Trial Complete',
                style: textTheme.headlineSmall,
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'How did this food go overall?',
              style: textTheme.bodyLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            PressableScale(
              child: SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: onMarkSuccessful,
                  icon: const Icon(Icons.check),
                  label: const Text('Mark Successful'),
                ),
              ),
            ),
            const SizedBox(height: 12),
            PressableScale(
              child: SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: onNeedsReview,
                  icon: const Icon(Icons.flag_outlined),
                  label: const Text('Needs Review'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
