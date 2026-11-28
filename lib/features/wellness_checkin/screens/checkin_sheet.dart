import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/animation/motion.dart';
import '../../../core/constants/observation_tags.dart';
import '../../../core/constants/ui_copy.dart';
import '../../../core/utils/display_format_utils.dart';
import '../../../core/widgets/app_snack_bar.dart';
import '../../../core/widgets/section_label.dart';
import '../../../domain/entities/trial_stage.dart';
import '../../../domain/entities/wellness_checkin.dart';
import '../../home/application/active_trial_provider.dart';
import '../application/checkin_provider.dart';
import '../widgets/checkin_action_bar.dart';
import '../widgets/end_trial_prompt_sheet.dart';
import '../widgets/intensity_selector.dart';
import '../widgets/mood_option_button.dart';
import '../widgets/mood_presentation.dart';
import '../widgets/personal_notes_field.dart';
import '../widgets/observation_tag_grid.dart';
import '../widgets/time_after_eating_picker.dart';
import '../../../app/theme/app_theme.dart';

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
  bool _submitting = false;

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  /// Drops focus (and the keyboard). This is a full screen reached by a
  /// deliberate tap, so back and Cancel just cancel without confirmation; this
  /// plus `keyboardDismissBehavior` is how the keyboard closes.
  void _unfocus() => FocusManager.instance.primaryFocus?.unfocus();

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final stage = ref.watch(activeTrialProvider.select((a) => a.value?.stage));
    final mood = _selectedMood;
    // Tags, intensity and timing share this gate (also used by
    // EditCheckInDialog); nothing to observe when nothing's wrong.
    final reactionMood =
        (mood != null && mood.hasReactionDetails) ? mood : null;
    final showReactionDetails = reactionMood != null;
    final animDuration = AppMotion.resolve(context, AppMotion.normal);

    return PopScope(
      // Block swipe-back during a save; IgnorePointer only stops touches.
      canPop: !_submitting,
      child: Scaffold(
        appBar: AppBar(title: const Text(UiCopy.checkInScreenTitle)),
        body: IgnorePointer(
          ignoring: _submitting,
          // Tap anywhere in the body unfocuses. `translucent` so it never
          // steals the tap; no drag recognizer, which could contest ListView's
          // scroll (that case uses keyboardDismissBehavior).
          child: GestureDetector(
            behavior: HitTestBehavior.translucent,
            // Excluded from semantics: screen readers don't have this problem
            // and it would add an unlabeled activation.
            excludeFromSemantics: true,
            onTap: _unfocus,
            child: ListView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              padding: EdgeInsets.fromLTRB(
                16,
                16,
                16,
                MediaQuery.paddingOf(context).bottom + 16,
              ),
              children: [
                if (stage != null) ...[
                  Text(
                    'Log your current experience during '
                    'Stage ${stage.ordinal}: ${stage.shortLabel}.',
                    style: textTheme.bodyLarge
                        ?.copyWith(color: colorScheme.onSurfaceVariant),
                  ),
                  const SizedBox(height: 20),
                ],
                const SectionLabel('HOW ARE YOU FEELING?'),
                const SizedBox(height: 12),
                Row(
                  children: [
                    for (final (i, option) in CheckInMood.values.indexed) ...[
                      if (i > 0) const SizedBox(width: 12),
                      Expanded(
                        child: MoodOptionButton(
                          icon: option.icon,
                          label: DisplayFormat.moodLabel(option),
                          selected: mood == option,
                          selectedColor:
                              AppTheme.moodColor(colorScheme, option),
                          onTap: () => _selectMood(option),
                        ),
                      ),
                    ],
                  ],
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
                              top: showReactionDetails ? 24 : 28),
                          child: _NotesSection(controller: _noteController),
                        ),
                ),
                const SizedBox(height: 32),
                CheckInActionBar(
                  saving: _submitting,
                  onCancel: () => context.pop(),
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
        });
      case CheckInMood.notSure:
        setState(() => _selectedMood = mood);
      case CheckInMood.bad:
        _handleFeltBadTap();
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

  Future<void> _handleFeltBadTap() async {
    final choice = await EndTrialPromptSheet.show(context);
    if (!mounted) return;
    if (choice == EndTrialChoice.keepActive) {
      setState(() => _selectedMood = CheckInMood.bad);
    } else if (choice == EndTrialChoice.endNow) {
      await _endTrialNow();
    }
  }

  Future<void> _submit() async {
    if (_selectedMood == null) return;
    await _performSubmission(mood: _selectedMood!, endTrial: false);
  }

  Future<void> _endTrialNow() async {
    await _performSubmission(mood: CheckInMood.bad, endTrial: true);
  }

  Future<void> _performSubmission(
      {required CheckInMood mood, required bool endTrial}) async {
    if (_submitting) return;
    setState(() => _submitting = true);
    final note = _noteController.text.trim();

    try {
      // Intensity and timing apply only to moods with reaction details. They're
      // already null for "Felt Good", but this guards the submit path rather
      // than relying on the UI.
      final includeReactionDetails = mood.hasReactionDetails;
      await ref.read(checkInProvider.notifier).submitCheckIn(
            mood: mood,
            observationTags: _selectedTags.toList(),
            note: note.isEmpty ? null : note,
            intensity: includeReactionDetails ? _intensity : null,
            timeAfterEating: includeReactionDetails ? _timeAfterEating : null,
            endTrial: endTrial,
          );
      if (mounted) context.pop();
    } catch (e) {
      if (mounted) {
        setState(() => _submitting = false);
        AppSnackBar.error(
          context,
          'Couldn\'t ${endTrial ? 'end trial' : 'save check-in'}. '
          'Please try again.',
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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionLabel(UiCopy.checkInObservationsHeader),
        const SizedBox(height: 12),
        ObservationTagGrid(
          primaryTags: ObservationTags.primaryFor(mood),
          moreTags: ObservationTags.secondaryFor(mood),
          selectedTags: selectedTags,
          onToggle: onToggleTag,
        ),
        const SizedBox(height: 24),
        const SectionLabel(UiCopy.checkInIntensityHeader),
        const SizedBox(height: 12),
        IntensitySelector(value: intensity, onChanged: onIntensityChanged),
        const SizedBox(height: 24),
        const SectionLabel(UiCopy.checkInTimeHeader),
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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionLabel(UiCopy.checkInNotesHeader),
        const SizedBox(height: 12),
        PersonalNotesField(
          controller: controller,
          hintText: UiCopy.checkInNotesHint,
        ),
      ],
    );
  }
}
