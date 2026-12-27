import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:reintro_log/core/animation/motion.dart';
import 'package:reintro_log/core/constants/ui_copy.dart';
import 'package:reintro_log/core/widgets/app_popup_menu.dart';
import 'package:reintro_log/core/widgets/confirm_dialog.dart';
import 'package:reintro_log/core/widgets/state_views.dart';
import 'package:reintro_log/domain/entities/food.dart';
import 'package:reintro_log/domain/entities/trial_stage.dart';
import 'package:reintro_log/features/food_vault/application/food_vault_provider.dart';
import 'package:reintro_log/features/trial_workflow/application/trial_workflow_provider.dart';
import 'package:reintro_log/features/home/application/active_trial_provider.dart';
import 'package:reintro_log/features/home/widgets/active_trial_dashboard.dart';
import 'package:reintro_log/features/home/widgets/no_active_trial_view.dart';
import 'package:reintro_log/core/widgets/app_snack_bar.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  /// Guards against re-entry (e.g. a double tap) while a trial transition is in
  /// flight; reset in `finally`.
  bool _trialActionInProgress = false;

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
                      UiCopy.deletedFoodName;

            return ActiveTrialDashboard(
              trial: trial,
              foodName: foodName,
              isBusy: _trialActionInProgress,
              onStartTimer: _startCurrentStageTimer,
              onAdvanceStage: _advanceStage,
              onMarkSuccessful: () => _confirmEndTrial(FoodStatus.successful),
              onNeedsReview: () => _confirmEndTrial(FoodStatus.needsReview),
              onLogCheckIn: () => context.push('/checkin'),
            );
          },
        ),
      ),
    );
  }

  Future<void> _startCurrentStageTimer() async {
    if (_trialActionInProgress) return;
    setState(() => _trialActionInProgress = true);
    try {
      await ref.read(trialWorkflowProvider.notifier).startCurrentStageTimer();
    } catch (e) {
      if (mounted) {
        AppSnackBar.error(
          context,
          'Couldn\'t start the timer. Please try again.',
          error: e,
        );
      }
    } finally {
      if (mounted) setState(() => _trialActionInProgress = false);
    }
  }

  Future<void> _advanceStage() async {
    if (_trialActionInProgress) return;
    setState(() => _trialActionInProgress = true);
    try {
      await ref.read(trialWorkflowProvider.notifier).advanceStage();
    } catch (e) {
      if (mounted) {
        AppSnackBar.error(
          context,
          'Couldn\'t move to the next stage. Please try again.',
          error: e,
        );
      }
    } finally {
      if (mounted) setState(() => _trialActionInProgress = false);
    }
  }

  Future<void> _confirmCancelTrial() async {
    if (_trialActionInProgress) return;
    final confirmed = await confirmDestructiveAction(
      context,
      title: 'Discard this food trial?',
      message:
          'Discards all progress without saving it to history. The '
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
          context,
          'Couldn\'t discard this trial. Please try again.',
          error: e,
        );
      }
    } finally {
      if (mounted) setState(() => _trialActionInProgress = false);
    }
  }

  Future<void> _confirmEndTrial(FoodStatus outcome) async {
    if (_trialActionInProgress) return;
    final label = outcome == FoodStatus.successful
        ? 'Mark Successful'
        : 'Needs Review';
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
          context,
          'Couldn\'t update this trial. Please try again.',
          error: e,
        );
      }
    } finally {
      if (mounted) setState(() => _trialActionInProgress = false);
    }
  }
}
