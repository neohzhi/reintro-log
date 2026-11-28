import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/observation_tags.dart';
import '../../../core/utils/display_format_utils.dart';
import '../../../core/widgets/dialog_action_button_style.dart';
import '../../../core/widgets/dialog_discard_guard.dart';
import '../../../domain/entities/wellness_checkin.dart';
import '../application/checkin_provider.dart';
import 'confirm_delete_checkin.dart';
import 'intensity_selector.dart';
import 'observation_tag_grid.dart';
import 'personal_notes_field.dart';
import 'time_after_eating_picker.dart';
import '../../../app/theme/app_theme.dart';
import '../../../core/widgets/app_snack_bar.dart';
import '../../../core/widgets/semantic_heading.dart';

class EditCheckInDialog extends ConsumerStatefulWidget {
  final String foodId;
  final WellnessCheckIn checkIn;

  const EditCheckInDialog({
    super.key,
    required this.foodId,
    required this.checkIn,
  });

  @override
  ConsumerState<EditCheckInDialog> createState() => _EditCheckInDialogState();
}

class _EditCheckInDialogState extends ConsumerState<EditCheckInDialog>
    with DialogDiscardGuardMixin<EditCheckInDialog> {
  late final Set<String> _selectedTags = {...widget.checkIn.observationTags};
  late int? _intensity = widget.checkIn.intensity;
  late TimeAfterEating? _timeAfterEating = widget.checkIn.timeAfterEating;
  late final _noteController =
      TextEditingController(text: widget.checkIn.note ?? '');
  bool _saving = false;

  /// True once tags, intensity, timing or note differ from what the dialog
  /// opened with.
  @override
  bool get hasUnsavedChanges {
    final initialTags = widget.checkIn.observationTags.toSet();
    final initialNote = (widget.checkIn.note ?? '').trim();
    final tagsChanged = _selectedTags.length != initialTags.length ||
        _selectedTags.any((tag) => !initialTags.contains(tag));
    return tagsChanged ||
        _noteController.text.trim() != initialNote ||
        _intensity != widget.checkIn.intensity ||
        _timeAfterEating != widget.checkIn.timeAfterEating;
  }

  @override
  String get discardHintMessage => 'Tap Cancel to discard these changes.';

  @override
  void initState() {
    super.initState();
    // Tag toggles already call setState; only free typing in the note needs a
    // listener to rebuild.
    _noteController.addListener(_handleFieldsChanged);
  }

  void _handleFieldsChanged() => setState(() {});

  @override
  void dispose() {
    _noteController.removeListener(_handleFieldsChanged);
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final moodLabel = DisplayFormat.moodLabel(
      widget.checkIn.mood,
      endedTrial: widget.checkIn.endedTrial,
    );
    final showReactionDetails = widget.checkIn.mood.hasReactionDetails;

    return buildDiscardGuard(
      dialog: AlertDialog(
        title: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Edit Check-In'),
            discardHintBanner,
          ],
        ),
        // Tapping empty space dismisses the keyboard without closing the
        // dialog. `translucent` lets taps still reach tags and buttons.
        content: GestureDetector(
          behavior: HitTestBehavior.translucent,
          // Excluded from semantics: screen readers don't need it, and it
          // would be an unlabeled tap target over the tags and note.
          excludeFromSemantics: true,
          onTap: () => FocusScope.of(context).unfocus(),
          // AlertDialog sizes to intrinsic width, which a wrapping multiline
          // TextField can't provide ("RenderEditable does not support
          // returning intrinsic dimensions"). Pinning to double.maxFinite
          // avoids the query and stops width jitter while typing.
          child: SizedBox(
            width: double.maxFinite,
            child: SingleChildScrollView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '$moodLabel · ${DisplayFormat.dateTime(widget.checkIn.timestamp)}',
                    style: textTheme.bodySmall,
                  ),
                  if (showReactionDetails) ...[
                    const SizedBox(height: 16),
                    SemanticHeading(
                      child: Text('Observations',
                          style: Theme.of(context).textTheme.labelLarge),
                    ),
                    const SizedBox(height: 8),
                    ObservationTagGrid(
                      primaryTags:
                          ObservationTags.primaryFor(widget.checkIn.mood),
                      moreTags:
                          ObservationTags.secondaryFor(widget.checkIn.mood),
                      selectedTags: _selectedTags,
                      onToggle: (tag) => setState(() {
                        if (_selectedTags.contains(tag)) {
                          _selectedTags.remove(tag);
                        } else {
                          _selectedTags.add(tag);
                        }
                      }),
                    ),
                    const SizedBox(height: 16),
                    SemanticHeading(
                      child: Text('Intensity',
                          style: Theme.of(context).textTheme.labelLarge),
                    ),
                    const SizedBox(height: 8),
                    IntensitySelector(
                      value: _intensity,
                      onChanged: (v) => setState(() => _intensity = v),
                    ),
                    const SizedBox(height: 16),
                    Text('Time After Eating',
                        style: Theme.of(context).textTheme.labelLarge),
                    const SizedBox(height: 8),
                    TimeAfterEatingPicker(
                      value: _timeAfterEating,
                      onChanged: (v) => setState(() => _timeAfterEating = v),
                    ),
                  ],
                  const SizedBox(height: 16),
                  // Starts at one line (less room than the full sheet), grows
                  // to six, then scrolls.
                  PersonalNotesField(
                    controller: _noteController,
                    minLines: 1,
                    maxLines: 6,
                  ),
                ],
              ),
            ),
          ),
        ),
        // Delete sits apart from Cancel/Save: three buttons in one row don't
        // fit at default sizing and AlertDialog would stack them vertically.
        // Cancel and Save are grouped as one entry.
        actionsAlignment: MainAxisAlignment.spaceBetween,
        actionsPadding: compactDialogActionsPadding,
        actions: [
          TextButton.icon(
            style: TextButton.styleFrom(
              foregroundColor: AppTheme.destructive,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            ),
            onPressed: _saving ? null : _delete,
            icon: const Icon(Icons.delete_outline, size: 18),
            label: const Text('Delete'),
          ),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('Cancel'),
              ),
              const SizedBox(width: 4),
              FilledButton(
                style: compactDialogFilledButtonStyle(context),
                onPressed: _saving ? null : _save,
                child: _saving
                    ? const DialogButtonSpinner(semanticLabel: 'Saving')
                    : const Text('Save'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Future<void> _save() async {
    if (_saving) return;
    setState(() => _saving = true);
    try {
      await ref.read(checkInProvider.notifier).updateCheckIn(
            foodId: widget.foodId,
            checkInId: widget.checkIn.id,
            observationTags: _selectedTags.toList(),
            note: _noteController.text.trim().isEmpty
                ? null
                : _noteController.text.trim(),
            intensity: _intensity,
            timeAfterEating: _timeAfterEating,
          );
      if (!mounted) return;
      Navigator.of(context).pop();
    } catch (e) {
      if (mounted) {
        AppSnackBar.error(
            context, 'Couldn\'t save this check-in. Please try again.',
            error: e);
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _delete() async {
    if (_saving) return;
    final confirmed = await confirmDeleteCheckIn(context);
    if (!confirmed) return;
    if (!mounted) return;

    setState(() => _saving = true);
    try {
      await ref.read(checkInProvider.notifier).deleteCheckIn(
            foodId: widget.foodId,
            checkInId: widget.checkIn.id,
          );
      if (!mounted) return;
      Navigator.of(context).pop();
    } catch (e) {
      if (mounted) {
        AppSnackBar.error(
            context, 'Couldn\'t delete this check-in. Please try again.',
            error: e);
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }
}
