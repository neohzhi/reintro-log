import 'dart:async' show unawaited;

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reintro_log/app/theme/app_theme.dart';
import 'package:reintro_log/core/animation/motion.dart';
import 'package:reintro_log/core/constants/observation_tags.dart';
import 'package:reintro_log/core/l10n/domain_l10n.dart';
import 'package:reintro_log/core/utils/display_format_utils.dart';
import 'package:reintro_log/core/widgets/app_snack_bar.dart';
import 'package:reintro_log/core/widgets/confirm_dialog.dart';
import 'package:reintro_log/core/widgets/dismiss_keyboard_on_tap.dart';
import 'package:reintro_log/core/widgets/section_label.dart';
import 'package:reintro_log/domain/entities/trial_stage.dart';
import 'package:reintro_log/domain/entities/wellness_checkin.dart';
import 'package:reintro_log/features/home/application/active_trial_provider.dart';
import 'package:reintro_log/features/wellness_checkin/application/checkin_provider.dart';
import 'package:reintro_log/features/wellness_checkin/widgets/checkin_action_bar.dart';
import 'package:reintro_log/features/wellness_checkin/widgets/intensity_selector.dart';
import 'package:reintro_log/features/wellness_checkin/widgets/mood_option_button.dart';
import 'package:reintro_log/features/wellness_checkin/widgets/mood_presentation.dart';
import 'package:reintro_log/features/wellness_checkin/widgets/observation_tag_grid.dart';
import 'package:reintro_log/features/wellness_checkin/widgets/personal_notes_field.dart';
import 'package:reintro_log/features/wellness_checkin/widgets/time_after_eating_picker.dart';

class CheckInSheet extends ConsumerStatefulWidget {
  const CheckInSheet({super.key});

  @override
  ConsumerState<CheckInSheet> createState() => _CheckInSheetState();
}

class _CheckInSheetState extends ConsumerState<CheckInSheet> {
  CheckInMood? _selectedMood;
  final Set<String> _selectedTags = {};
  int? _intensity;
  TimeAfterEating? _timeAfterEating;
  final _noteController = TextEditingController();
  bool _hasNote = false;
  bool _endTrial = false;
  bool _submitting = false;

  bool get _isDirty =>
      _hasNote ||
      _selectedTags.isNotEmpty ||
      _intensity != null ||
      _timeAfterEating != null ||
      _endTrial;

  @override
  void initState() {
    super.initState();
    _noteController.addListener(_onNoteChanged);
  }

  void _onNoteChanged() {
    final hasNote = _noteController.text.trim().isNotEmpty;
    if (hasNote != _hasNote) {
      setState(() => _hasNote = hasNote);
    }
  }

  @override
  void dispose() {
    _noteController.removeListener(_onNoteChanged);
    _noteController.dispose();
    super.dispose();
  }

  /// Drops focus (and the keyboard). This plus `keyboardDismissBehavior` is
  /// how the keyboard closes.
  void _unfocus() => FocusManager.instance.primaryFocus?.unfocus();

  Future<void> _confirmDiscard() async {
    if (_submitting) return;
    final l10n = context.l10n;
    final confirmed = await confirmDestructiveAction(
      context,
      title: l10n.checkInDiscardTitle,
      message: l10n.checkInDiscardMessage,
      confirmLabel: l10n.checkInDiscardConfirm,
      cancelLabel: l10n.checkInKeepEditing,
    );
    if (confirmed == true && mounted) {
      context.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final stage = ref.watch(activeTrialProvider.select((a) => a.value?.stage));
    final mood = _selectedMood;
    // Tags, intensity and timing share this gate (also used by
    // EditCheckInDialog); nothing to observe when nothing's wrong.
    final reactionMood = (mood != null && mood.hasReactionDetails)
        ? mood
        : null;
    final showReactionDetails = reactionMood != null;
    final animDuration = AppMotion.resolve(context, AppMotion.normal);

    final l10n = context.l10n;
    return PopScope(
      canPop: !_submitting && !_isDirty,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && !_submitting) {
          _confirmDiscard();
        }
      },
      child: Scaffold(
        appBar: AppBar(title: Text(l10n.checkInTitle)),
        body: IgnorePointer(
          ignoring: _submitting,
          // A tap recognizer only: a drag recognizer could contest ListView's
          // scroll (dragging dismisses via keyboardDismissBehavior instead).
          child: DismissKeyboardOnTap(
            onTap: _unfocus,
            child: ListView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              padding: EdgeInsetsDirectional.fromSTEB(
                16,
                16,
                16,
                MediaQuery.paddingOf(context).bottom + 16,
              ),
              children: [
                if (stage != null) ...[
                  Text(
                    l10n.checkInStagePrompt(
                      stage.ordinal,
                      localizedStageShortLabel(stage, l10n),
                    ),
                    style: textTheme.bodyLarge?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
                SectionLabel(l10n.checkInHowFeeling),
                const SizedBox(height: 12),
                _MoodSelector(selectedMood: mood, onSelect: _selectMood),
                AnimatedSize(
                  duration: animDuration,
                  curve: Curves.easeOutCubic,
                  alignment: Alignment.topCenter,
                  child: mood != CheckInMood.bad
                      ? const SizedBox(width: double.infinity)
                      : Padding(
                          padding: const EdgeInsets.only(top: 20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              const _EmergencyGuidanceBanner(),
                              const SizedBox(height: 12),
                              _EndTrialSwitchCard(
                                value: _endTrial,
                                onChanged: (v) => setState(() => _endTrial = v),
                              ),
                            ],
                          ),
                        ),
                ),
                AnimatedSize(
                  duration: animDuration,
                  curve: Curves.easeOutCubic,
                  alignment: Alignment.topCenter,
                  child: reactionMood == null
                      ? const SizedBox(width: double.infinity)
                      : Padding(
                          padding: const EdgeInsets.only(top: 28),
                          child: _ReactionDetailsSection(
                            mood: reactionMood,
                            selectedTags: _selectedTags,
                            intensity: _intensity,
                            timeAfterEating: _timeAfterEating,
                            onToggleTag: _toggleTag,
                            onIntensityChanged: (v) =>
                                setState(() => _intensity = v),
                            onTimeChanged: (v) =>
                                setState(() => _timeAfterEating = v),
                          ),
                        ),
                ),
                AnimatedSize(
                  duration: animDuration,
                  curve: Curves.easeOutCubic,
                  alignment: Alignment.topCenter,
                  child: mood == null
                      ? const SizedBox(width: double.infinity)
                      : Padding(
                          padding: EdgeInsets.only(
                            top: showReactionDetails ? 24 : 28,
                          ),
                          child: _NotesSection(controller: _noteController),
                        ),
                ),
                const SizedBox(height: 32),
                CheckInActionBar(
                  saving: _submitting,
                  saveLabel: (mood == CheckInMood.bad && _endTrial)
                      ? l10n.checkInSaveAndEndTrialCta
                      : null,
                  onCancel: _isDirty ? _confirmDiscard : () => context.pop(),
                  onSave: mood == null ? null : _submit,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _selectMood(CheckInMood mood) {
    switch (mood) {
      case CheckInMood.good:
        setState(() {
          _selectedMood = mood;
          // "Felt Good" has no reaction details; drop tags chosen under a
          // previous mood.
          _selectedTags.clear();
          _intensity = null;
          _timeAfterEating = null;
          _endTrial = false;
        });
      case CheckInMood.notSure:
        setState(() {
          _selectedMood = mood;
          _endTrial = false;
        });
      case CheckInMood.bad:
        setState(() => _selectedMood = mood);
    }
  }

  void _toggleTag(String tag) {
    setState(() {
      if (_selectedTags.contains(tag)) {
        _selectedTags.remove(tag);
      } else {
        _selectedTags.add(tag);
      }
    });
  }

  Future<void> _submit() async {
    if (_selectedMood == null || _submitting) return;
    final endTrial = _selectedMood == CheckInMood.bad && _endTrial;
    if (endTrial) {
      final l10n = context.l10n;
      final confirmed = await confirmDestructiveAction(
        context,
        title: l10n.checkInEndTrialConfirmTitle,
        message: l10n.checkInEndTrialConfirmMessage,
        confirmLabel: l10n.checkInSaveAndEndTrialCta,
      );
      if (!confirmed || !mounted) return;
    }
    await _performSubmission(mood: _selectedMood!, endTrial: endTrial);
  }

  Future<void> _performSubmission({
    required CheckInMood mood,
    required bool endTrial,
  }) async {
    if (_submitting) return;
    setState(() => _submitting = true);
    final note = _noteController.text.trim();

    try {
      // Intensity and timing apply only to moods with reaction details. They're
      // already null for "Felt Good", but this guards the submit path rather
      // than relying on the UI.
      final includeReactionDetails = mood.hasReactionDetails;
      await ref
          .read(checkInProvider.notifier)
          .submitCheckIn(
            mood: mood,
            observationTags: _selectedTags.toList(),
            note: note.isEmpty ? null : note,
            intensity: includeReactionDetails ? _intensity : null,
            timeAfterEating: includeReactionDetails ? _timeAfterEating : null,
            endTrial: endTrial,
          );
      if (mounted) {
        unawaited(HapticFeedback.mediumImpact());
        context.pop();
      }
    } catch (e) {
      if (mounted) {
        setState(() => _submitting = false);
        AppSnackBar.error(
          context,
          endTrial
              ? context.l10n.checkInEndTrialError
              : context.l10n.checkInSaveError,
          error: e,
        );
      }
    }
  }
}

/// Tags, intensity and time-after-eating, shown only when
/// [CheckInMoodRules.hasReactionDetails]. A separate widget to keep the sheet's
/// build() readable.
class _ReactionDetailsSection extends StatelessWidget {
  final CheckInMood mood;
  final Set<String> selectedTags;
  final int? intensity;
  final TimeAfterEating? timeAfterEating;
  final ValueChanged<String> onToggleTag;
  final ValueChanged<int?> onIntensityChanged;
  final ValueChanged<TimeAfterEating?> onTimeChanged;

  const _ReactionDetailsSection({
    required this.mood,
    required this.selectedTags,
    required this.intensity,
    required this.timeAfterEating,
    required this.onToggleTag,
    required this.onIntensityChanged,
    required this.onTimeChanged,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionLabel(l10n.checkInObservationsHeader),
        const SizedBox(height: 12),
        ObservationTagGrid(
          primaryTags: ObservationTags.primaryFor(mood),
          moreTags: ObservationTags.secondaryFor(mood),
          selectedTags: selectedTags,
          onToggle: onToggleTag,
        ),
        const SizedBox(height: 24),
        SectionLabel(l10n.checkInIntensityHeader),
        const SizedBox(height: 12),
        IntensitySelector(value: intensity, onChanged: onIntensityChanged),
        const SizedBox(height: 24),
        SectionLabel(l10n.checkInTimeHeader),
        const SizedBox(height: 12),
        TimeAfterEatingPicker(value: timeAfterEating, onChanged: onTimeChanged),
      ],
    );
  }
}

class _NotesSection extends StatelessWidget {
  final TextEditingController controller;

  const _NotesSection({required this.controller});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionLabel(l10n.checkInNotesHeader),
        const SizedBox(height: 12),
        PersonalNotesField(
          controller: controller,
          hintText: l10n.checkInNotesHint,
          showLabel: false,
        ),
      ],
    );
  }
}

class _MoodSelector extends StatelessWidget {
  final CheckInMood? selectedMood;
  final ValueChanged<CheckInMood> onSelect;

  const _MoodSelector({required this.selectedMood, required this.onSelect});

  static const double _gap = 12;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final highContrast = MediaQuery.highContrastOf(context);
    final scaler = MediaQuery.textScalerOf(context);
    final direction = Directionality.of(context);
    final labelStyle = theme.textTheme.titleSmall?.copyWith(
      fontWeight: FontWeight.bold,
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        final maxWidth = constraints.maxWidth;
        final columnWidth = (maxWidth - _gap * 2) / 3;
        final innerWidth = columnWidth - 20;
        final shouldStack =
            maxWidth.isFinite &&
            (columnWidth < 96 ||
                scaler.scale(1.0) >= 1.75 ||
                _anyWordExceeds(
                  innerWidth: innerWidth,
                  style: labelStyle,
                  scaler: scaler,
                  direction: direction,
                  labels: [
                    for (final option in CheckInMood.values)
                      DisplayFormat.moodLabel(option, l10n),
                  ],
                ));

        MoodOptionButton buildOption(CheckInMood option) => MoodOptionButton(
          icon: option.icon,
          label: DisplayFormat.moodLabel(option, l10n),
          selected: selectedMood == option,
          selectedColor: AppTheme.moodColor(colorScheme, option),
          selectedLabelColor: AppTheme.moodTextColor(
            theme.brightness,
            colorScheme,
            option,
            highContrast: highContrast,
          ),
          compactHorizontal: shouldStack,
          onTap: () => onSelect(option),
        );

        if (shouldStack) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final (i, option) in CheckInMood.values.indexed) ...[
                if (i > 0) const SizedBox(height: 10),
                buildOption(option),
              ],
            ],
          );
        }

        return IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final (i, option) in CheckInMood.values.indexed) ...[
                if (i > 0) const SizedBox(width: _gap),
                Expanded(child: buildOption(option)),
              ],
            ],
          ),
        );
      },
    );
  }

  static bool _anyWordExceeds({
    required double innerWidth,
    required TextStyle? style,
    required TextScaler scaler,
    required TextDirection direction,
    required List<String> labels,
  }) {
    if (innerWidth <= 0) return true;
    for (final label in labels) {
      for (final word in label.split(RegExp(r'\s+'))) {
        if (word.isEmpty) continue;
        final painter = TextPainter(
          text: TextSpan(text: word, style: style),
          textDirection: direction,
          textScaler: scaler,
          maxLines: 1,
        )..layout();
        final width = painter.width;
        painter.dispose();
        if (width > innerWidth) return true;
      }
    }
    return false;
  }
}

class _EmergencyGuidanceBanner extends StatelessWidget {
  const _EmergencyGuidanceBanner();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final accentColor = AppTheme.destructiveText(
      theme.brightness,
      highContrast: MediaQuery.highContrastOf(context),
    );
    final backgroundColor = Color.alphaBlend(
      accentColor.withValues(alpha: 0.10),
      colorScheme.surface,
    );

    return Semantics(
      liveRegion: true,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsetsDirectional.symmetric(
          horizontal: 14,
          vertical: 12,
        ),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(AppTheme.radiusControl),
          border: Border.all(color: accentColor.withValues(alpha: 0.45)),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.warning_amber_rounded, color: accentColor, size: 22),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                context.l10n.checkInEmergencyGuidance,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onSurface,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _EndTrialSwitchCard extends StatelessWidget {
  final bool value;
  final ValueChanged<bool> onChanged;

  const _EndTrialSwitchCard({required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppTheme.radiusControl),
      side: BorderSide(
        color: AppTheme.destructive.withValues(alpha: value ? 0.6 : 0.25),
      ),
    );

    // Material (not DecoratedBox) so the ListTile's ink/splash has a proper
    // Material ancestor to paint on.
    return Material(
      color: AppTheme.destructive.withValues(alpha: 0.07),
      shape: shape,
      clipBehavior: Clip.antiAlias,
      child: SwitchListTile.adaptive(
        value: value,
        onChanged: onChanged,
        activeTrackColor: AppTheme.destructive,
        // The global switch theme paints the "on" thumb in the brand green,
        // which clashes with this red destructive track. onError is the
        // matching foreground for the error/destructive color.
        activeThumbColor: theme.colorScheme.onError,
        contentPadding: const EdgeInsetsDirectional.symmetric(
          horizontal: 16,
          vertical: 6,
        ),
        shape: shape,
        title: Text(
          context.l10n.checkInEndTrialSwitch,
          style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
        ),
      ),
    );
  }
}
