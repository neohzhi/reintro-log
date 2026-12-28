import 'package:material_ui/material_ui.dart';
import 'package:reintro_log/core/l10n/domain_l10n.dart';
import 'package:reintro_log/core/widgets/empty_state.dart';

class NoActiveTrialView extends StatelessWidget {
  final VoidCallback onStartTrial;

  const NoActiveTrialView({super.key, required this.onStartTrial});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return EmptyStateView(
      icon: Icons.restaurant_menu,
      illustrationAsset: 'empty_no_trial',
      title: l10n.homeNoActiveTrialTitle,
      body: l10n.homeNoActiveTrialBody,
      ctaLabel: l10n.homeStartTrialCta,
      onCta: onStartTrial,
    );
  }
}
