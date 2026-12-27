import 'package:material_ui/material_ui.dart';

import 'package:reintro_log/core/constants/ui_copy.dart';
import 'package:reintro_log/core/widgets/empty_state.dart';

class NoActiveTrialView extends StatelessWidget {
  final VoidCallback onStartTrial;

  const NoActiveTrialView({super.key, required this.onStartTrial});

  @override
  Widget build(BuildContext context) {
    return EmptyStateView(
      icon: Icons.restaurant_menu,
      illustrationAsset: 'empty_no_trial',
      title: UiCopy.noActiveTrialTitle,
      body: UiCopy.noActiveTrialBody,
      ctaLabel: UiCopy.startTrialCta,
      onCta: onStartTrial,
    );
  }
}
