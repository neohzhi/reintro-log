import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/animation/motion.dart';
import '../../../core/constants/ui_copy.dart';
import '../../../core/providers/repository_providers.dart';
import '../../../core/widgets/app_popup_menu.dart';
import '../../../core/widgets/confirm_dialog.dart';
import '../../../core/widgets/state_views.dart';
import '../../../domain/entities/food.dart';
import '../../../domain/entities/trial_stage.dart';
import '../../food_vault/application/food_vault_provider.dart';
import '../../trial_workflow/application/trial_workflow_provider.dart';
import '../application/active_trial_provider.dart';
import '../widgets/active_trial_dashboard.dart';
import '../widgets/no_active_trial_view.dart';
import '../../../core/widgets/app_snack_bar.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  bool _shownRecoveryNotice = false;

  /// Guards against re-entry (e.g. a double tap) while a cancel/end is in
  /// flight; reset in `finally`.
  bool _trialActionInProgress = false;

  @override
  void initState() {
    super.initState();
    // Once per Home mount, after the first frame so a SnackBar has a Scaffold;
    // guarded by _shownRecoveryNotice.
    WidgetsBinding.instance
        .addPostFrameCallback((_) => _maybeShowRecoveryNotice());
  }

  void _maybeShowRecoveryNotice() {
    if (_shownRecoveryNotice) return;
    if (!ref.read(dataRecoveryOccurredProvider)) return;
    _shownRecoveryNotice = true;
    // Cleared app-wide because go_router can recreate HomeScreen; the notice
    // should appear once per launch.
    ref.read(dataRecoveryOccurredProvider.notifier).consume();
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Some local data couldn\'t be read and had to be reset.',
        ),
        duration: Duration(seconds: 6),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final activeTrialAsync = ref.watch(activeTrialProvider);
    final currentTrial = activeTrialAsync.value;
    final canDiscardTrial =
        currentTrial != null && currentTrial.stage != TrialStage.complete;

    return Scaffold(
      appBar: AppBar(
        title: const Text(UiCopy.activeTrialScreenTitle),
        actions: [
          if (canDiscardTrial)
            AppPopupMenuButton<String>(
              tooltip: 'Trial options',
              enabled: !_trialActionInProgress,
              // A selected item whose `value` is null counts as the menu being
              // dismissed.
              onSelected: (_) => _confirmCancelTrial(),
              itemBuilder: (context) => [
                appMenuItem<String>(
                  value: 'discard',
                  label: UiCopy.discardTrialCta,
                  icon: Icons.delete_outline,
                  destructive: true,
                ),
              ],
            ),
        ],
      ),
      body: StateFade(
        stateKey: activeTrialAsync.when(
          loading: () => 'loading',
          error: (e, st) => 'error',
          data: (trial) => trial == null ? 'empty' : 'trial',
        ),
        child: activeTrialAsync.when(
          loading: () => const LoadingStateView(),
          error: (e, st) => ErrorStateView(
            error: e,
            onRetry: () => ref.invalidate(activeTrialProvider),
          ),
          data: (trial) {
            if (trial == null) {
              return NoActiveTrialView(
                onStartTrial: () => context.push('/start-trial'),
              );
            }

            final foodsAsync = ref.watch(allFoodsProvider);
            final foods = foodsAsync.value;
            final foodName = foods == null
                ? (foodsAsync.hasError ? 'Food unavailable' : '…')
                : foods.where((f) => f.id == trial.foodId).firstOrNull?.name ??
                    'Deleted Food';

            return ActiveTrialDashboard(
              trial: trial,
              foodName: foodName,
              onStartTimer: () {
                ref
                    .read(trialWorkflowProvider.notifier)
                    .startCurrentStageTimer();
              },
              onAdvanceStage: () {
                ref.read(trialWorkflowProvider.notifier).advanceStage();
              },
              onMarkSuccessful: () => _confirmEndTrial(FoodStatus.successful),
              onNeedsReview: () => _confirmEndTrial(FoodStatus.needsReview),
              onLogCheckIn: () => context.push('/checkin'),
            );
          },
        ),
      ),
    );
  }

  Future<void> _confirmCancelTrial() async {
    if (_trialActionInProgress) return;
    final confirmed = await confirmDestructiveAction(
      context,
      title: 'Discard this food trial?',
      message: 'Discards all progress without saving it to history. The '
          'food\'s status stays unchanged.',
      confirmLabel: UiCopy.discardTrialCta,
      cancelLabel: 'Keep Going',
    );
    if (confirmed != true) return;
    if (!mounted) return;

    setState(() => _trialActionInProgress = true);
    try {
      await ref.read(trialWorkflowProvider.notifier).cancelTrial();
    } catch (e) {
      if (mounted) {
        AppSnackBar.error(
            context, 'Couldn\'t discard this trial. Please try again.',
            error: e);
      }
    } finally {
      if (mounted) setState(() => _trialActionInProgress = false);
    }
  }

  Future<void> _confirmEndTrial(
    FoodStatus outcome,
  ) async {
    if (_trialActionInProgress) return;
    final label =
        outcome == FoodStatus.successful ? 'Mark Successful' : 'Needs Review';
    final confirmed = await confirmAction(
      context,
      title: '$label?',
      message: outcome == FoodStatus.successful
          ? 'This closes the trial and marks this food as successful in your Food Vault.'
          : 'This closes the trial and marks this food as needing review in your Food Vault.',
      confirmLabel: label,
    );
    if (confirmed != true) return;
    if (!mounted) return;

    setState(() => _trialActionInProgress = true);
    try {
      await ref.read(trialWorkflowProvider.notifier).endTrial(outcome);
    } catch (e) {
      if (mounted) {
        AppSnackBar.error(
            context, 'Couldn\'t update this trial. Please try again.',
            error: e);
      }
    } finally {
      if (mounted) setState(() => _trialActionInProgress = false);
    }
  }
}
