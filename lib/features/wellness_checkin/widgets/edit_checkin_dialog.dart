import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reintro_log/app/theme/app_theme.dart';
import 'package:reintro_log/core/constants/observation_tags.dart';
import 'package:reintro_log/core/l10n/domain_l10n.dart';
import 'package:reintro_log/core/utils/a11y_announce.dart';
import 'package:reintro_log/core/utils/display_format_utils.dart';
import 'package:reintro_log/core/widgets/button_spinner.dart';
import 'package:reintro_log/core/widgets/dialog_action_button_style.dart';
import 'package:reintro_log/core/widgets/dialog_discard_guard.dart';
import 'package:reintro_log/core/widgets/dismiss_keyboard_on_tap.dart';
import 'package:reintro_log/domain/entities/wellness_checkin.dart';
import 'package:reintro_log/features/wellness_checkin/application/checkin_provider.dart';
import 'package:reintro_log/features/wellness_checkin/widgets/confirm_delete_checkin.dart';
import 'package:reintro_log/features/wellness_checkin/widgets/intensity_selector.dart';
import 'package:reintro_log/features/wellness_checkin/widgets/observation_tag_grid.dart';
import 'package:reintro_log/features/wellness_checkin/widgets/personal_notes_field.dart';
import 'package:reintro_log/features/wellness_checkin/widgets/time_after_eating_picker.dart';
import 'package:reintro_log/core/widgets/semantic_heading.dart';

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
  late final _noteController = TextEditingController(
    text: widget.checkIn.note ?? '',
  );
  bool _saving = false;
  bool _wasDirty = false;
  String? _errorMessage;

  @override
  bool get isBusy => _saving;

  /// True once tags, intensity, timing or note differ from what the dialog
  /// opened with.
  @override
  bool get hasUnsavedChanges {
    final initialTags = widget.checkIn.observationTags.toSet();
    final initialNote = (widget.checkIn.note ?? '').trim();
    final tagsChanged =
        _selectedTags.length != initialTags.length ||
        _selectedTags.any((tag) => !initialTags.contains(tag));
    return tagsChanged ||
        _noteController.text.trim() != initialNote ||
        _intensity != widget.checkIn.intensity ||
        _timeAfterEating != widget.checkIn.timeAfterEating;
  }

  @override
  String get discardHintMessage => context.l10n.editCheckInDiscardHint;

  @override
  void initState() {
    super.initState();
    _wasDirty = hasUnsavedChanges;
    // Rebuild only when the dirty flag transitions so typing in notes doesn't
    // rebuild the entire tag grid, intensity selector, and timing picker.
    _noteController.addListener(_handleFieldsChanged);
  }

  void _handleFieldsChanged() {
    final dirty = hasUnsavedChanges;
    if (dirty != _wasDirty) {
      setState(() => _wasDirty = dirty);
    }
  }

  @override
  void dispose() {
    _noteController.removeListener(_handleFieldsChanged);
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context);
    final moodLabel = DisplayFormat.moodLabel(
      widget.checkIn.mood,
      l10n,
      endedTrial: widget.checkIn.endedTrial,
    );
    final showReactionDetails = widget.checkIn.mood.hasReactionDetails;

    return buildDiscardGuard(
      dialog: AlertDialog(
        title: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [Text(l10n.editCheckInTitle), discardHintBanner],
        ),
        content: DismissKeyboardOnTap(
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
                    l10n.editCheckInMetaSummary(
                      moodLabel,
                      DisplayFormat.dateTime(widget.checkIn.timestamp, locale),
                    ),
                    style: textTheme.bodySmall,
                  ),
                  if (showReactionDetails) ...[
                    const SizedBox(height: 16),
                    SemanticHeading(
                      child: Text(
                        l10n.editCheckInObservationsLabel,
                        style: Theme.of(context).textTheme.labelLarge,
                      ),
                    ),
                    const SizedBox(height: 8),
                    ObservationTagGrid(
                      primaryTags: ObservationTags.primaryFor(
                        widget.checkIn.mood,
                      ),
                      moreTags: ObservationTags.secondaryFor(
                        widget.checkIn.mood,
                      ),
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
                      child: Text(
                        l10n.editCheckInIntensityLabel,
                        style: Theme.of(context).textTheme.labelLarge,
                      ),
                    ),
                    const SizedBox(height: 8),
                    IntensitySelector(
                      value: _intensity,
                      onChanged: (v) => setState(() => _intensity = v),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      l10n.editCheckInTimeLabel,
                      style: Theme.of(context).textTheme.labelLarge,
                    ),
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
                  if (_errorMessage != null) ...[
                    const SizedBox(height: 12),
                    Semantics(
                      liveRegion: true,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.error_outline,
                            size: 16,
                            color: AppTheme.destructiveText(
                              Theme.of(context).brightness,
                              highContrast: MediaQuery.highContrastOf(context),
                            ),
                          ),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              _errorMessage!,
                              style: textTheme.bodySmall?.copyWith(
                                color: AppTheme.destructiveText(
                                  Theme.of(context).brightness,
                                  highContrast: MediaQuery.highContrastOf(
                                    context,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
        // Delete sits apart from Cancel/Save: three buttons in one row don't
        // fit at default sizing and AlertDialog would stack them vertically.
        // Wrap keeps Cancel and Save grouped at 1x while preventing overflow at
        // large text sizes.
        actionsAlignment: MainAxisAlignment.spaceBetween,
        actionsPadding: compactDialogActionsPadding,
        actions: [
          TextButton.icon(
            style: TextButton.styleFrom(
              foregroundColor: AppTheme.destructiveText(
                Theme.of(context).brightness,
                highContrast: MediaQuery.highContrastOf(context),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            ),
            onPressed: _saving ? null : _delete,
            icon: const Icon(Icons.delete_outline, size: 18),
            label: Text(l10n.commonDelete),
          ),
          Wrap(
            spacing: 4,
            runSpacing: 4,
            alignment: WrapAlignment.end,
            children: [
              TextButton(
                onPressed: _saving ? null : () => Navigator.of(context).pop(),
                child: Text(l10n.commonCancel),
              ),
              FilledButton(
                style: compactDialogFilledButtonStyle(context),
                onPressed: _saving ? null : _save,
                child: _saving
                    ? ButtonSpinner(semanticLabel: l10n.commonSaving)
                    : Text(l10n.commonSave),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Future<void> _save() async {
    if (_saving) return;
    setState(() {
      _saving = true;
      _errorMessage = null;
    });
    try {
      await ref
          .read(checkInProvider.notifier)
          .updateCheckIn(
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
    } catch (_) {
      if (mounted) {
        final msg = context.l10n.editCheckInSaveError;
        setState(() => _errorMessage = msg);
        announceValidationErrors(context, [msg]);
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

    setState(() {
      _saving = true;
      _errorMessage = null;
    });
    try {
      await ref
          .read(checkInProvider.notifier)
          .deleteCheckIn(foodId: widget.foodId, checkInId: widget.checkIn.id);
      if (!mounted) return;
      Navigator.of(context).pop();
    } catch (_) {
      if (mounted) {
        final msg = context.l10n.checkInDeleteError;
        setState(() => _errorMessage = msg);
        announceValidationErrors(context, [msg]);
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }
}
