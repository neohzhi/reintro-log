import 'dart:async' show unawaited;

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reintro_log/core/animation/motion.dart';
import 'package:reintro_log/core/l10n/domain_l10n.dart';
import 'package:reintro_log/core/widgets/app_popup_menu.dart';
import 'package:reintro_log/core/widgets/app_snack_bar.dart';
import 'package:reintro_log/core/widgets/confirm_dialog.dart';
import 'package:reintro_log/core/widgets/state_views.dart';
import 'package:reintro_log/domain/entities/active_trial.dart';
import 'package:reintro_log/domain/entities/food.dart';
import 'package:reintro_log/domain/entities/trial_stage.dart';
import 'package:reintro_log/features/food_vault/application/food_vault_provider.dart';
import 'package:reintro_log/features/home/application/active_trial_provider.dart';
import 'package:reintro_log/features/home/widgets/active_trial_dashboard.dart';
import 'package:reintro_log/features/home/widgets/no_active_trial_view.dart';
import 'package:reintro_log/features/trial_workflow/application/trial_workflow_provider.dart';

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
    final l10n = context.l10n;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.homeTitle),
        actions: [
          if (canDiscardTrial)
            AppPopupMenuButton<String>(
              tooltip: l10n.homeTrialOptionsTooltip,
              enabled: !_trialActionInProgress,
              // A selected item whose `value` is null counts as the menu being
              // dismissed.
              onSelected: (_) => _confirmCancelTrial(),
              itemBuilder: (context) => [
                appMenuItem<String>(
                  value: 'discard',
                  label: context.l10n.homeDiscardTrialCta,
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
                ? (foodsAsync.hasError ? l10n.commonFoodUnavailable : '…')
                : foods.where((f) => f.id == trial.foodId).firstOrNull?.name ??
                      l10n.commonDeletedFoodName;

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
      if (mounted) unawaited(HapticFeedback.lightImpact());
    } catch (e) {
      if (mounted) {
        AppSnackBar.error(context, context.l10n.homeStartTimerError, error: e);
      }
    } finally {
      if (mounted) setState(() => _trialActionInProgress = false);
    }
  }

  Future<void> _advanceStage() async {
    if (_trialActionInProgress) return;
    setState(() => _trialActionInProgress = true);
    try {
      final previous = await ref
          .read(trialWorkflowProvider.notifier)
          .advanceStage();
      if (previous != null && mounted) {
        unawaited(HapticFeedback.mediumImpact());
        final l10n = context.l10n;
        final nextStage = previous.stage.next;
        final message = nextStage == TrialStage.complete
            ? l10n.homeStageAdvancedCompleteSnack
            : l10n.homeStageAdvancedSnack(
                nextStage!.ordinal,
                localizedStageShortLabel(nextStage, l10n),
              );
        AppSnackBar.success(
          context,
          message,
          action: SnackBarAction(
            label: l10n.commonUndo,
            onPressed: () => _undoAdvanceStage(previous),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        AppSnackBar.error(
          context,
          context.l10n.homeAdvanceStageError,
          error: e,
        );
      }
    } finally {
      if (mounted) setState(() => _trialActionInProgress = false);
    }
  }

  Future<void> _undoAdvanceStage(ActiveTrial previous) async {
    if (_trialActionInProgress) return;
    setState(() => _trialActionInProgress = true);
    try {
      final restored = await ref
          .read(trialWorkflowProvider.notifier)
          .restoreStage(previous);
      if (restored && mounted) {
        unawaited(HapticFeedback.lightImpact());
      }
    } catch (e) {
      if (mounted) {
        AppSnackBar.error(context, context.l10n.homeUndoAdvanceError, error: e);
      }
    } finally {
      if (mounted) setState(() => _trialActionInProgress = false);
    }
  }

  Future<void> _confirmCancelTrial() async {
    if (_trialActionInProgress) return;
    final l10n = context.l10n;
    final confirmed = await confirmDestructiveAction(
      context,
      title: l10n.homeDiscardTrialTitle,
      message: l10n.homeDiscardTrialMessage,
      confirmLabel: l10n.homeDiscardTrialCta,
      cancelLabel: l10n.homeKeepGoing,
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
          context.l10n.homeDiscardTrialError,
          error: e,
        );
      }
    } finally {
      if (mounted) setState(() => _trialActionInProgress = false);
    }
  }

  Future<void> _confirmEndTrial(FoodStatus outcome) async {
    if (_trialActionInProgress) return;
    final l10n = context.l10n;
    final label = outcome == FoodStatus.successful
        ? l10n.homeMarkSuccessful
        : l10n.statusNeedsReview;
    final confirmed = await confirmAction(
      context,
      title: l10n.homeEndTrialConfirmTitle(label),
      message: outcome == FoodStatus.successful
          ? l10n.homeEndTrialSuccessfulMessage
          : l10n.homeEndTrialNeedsReviewMessage,
      confirmLabel: label,
    );
    if (confirmed != true) return;
    if (!mounted) return;

    setState(() => _trialActionInProgress = true);
    try {
      await ref.read(trialWorkflowProvider.notifier).endTrial(outcome);
      if (mounted) unawaited(HapticFeedback.mediumImpact());
    } catch (e) {
      if (mounted) {
        AppSnackBar.error(context, context.l10n.homeUpdateTrialError, error: e);
      }
    } finally {
      if (mounted) setState(() => _trialActionInProgress = false);
    }
  }
}
