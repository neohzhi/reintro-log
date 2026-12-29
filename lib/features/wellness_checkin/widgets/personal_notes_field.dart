import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reintro_log/core/l10n/domain_l10n.dart';
import 'package:reintro_log/core/utils/display_format_utils.dart';
import 'package:reintro_log/domain/entities/wellness_checkin.dart';

/// Optional personal notes box shared by the check-in sheet and edit dialog.
class PersonalNotesField extends StatelessWidget {
  final TextEditingController controller;
  final String? hintText;
  final int minLines;
  final int maxLines;

  const PersonalNotesField({
    super.key,
    required this.controller,
    this.hintText,
    this.minLines = 3,
    this.maxLines = 8,
  });

  static const double _counterThreshold = 0.8;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      minLines: minLines,
      maxLines: maxLines,
      keyboardType: TextInputType.multiline,
      textCapitalization: TextCapitalization.sentences,
      maxLength: WellnessCheckIn.maxNoteLength,
      maxLengthEnforcement: MaxLengthEnforcement.enforced,
      buildCounter: _buildCounter,
      decoration: InputDecoration(
        labelText: context.l10n.checkInNotesLabel,
        hintText: hintText,
        alignLabelWithHint: true,
      ),
    );
  }

  static Widget? _buildCounter(
    BuildContext context, {
    required int currentLength,
    required bool isFocused,
    required int? maxLength,
  }) {
    if (maxLength == null || currentLength < maxLength * _counterThreshold) {
      return null;
    }
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context);
    final atLimit = currentLength >= maxLength;
    final currentText = DisplayFormat.integer(currentLength, locale);
    final maxText = DisplayFormat.integer(maxLength, locale);
    return Semantics(
      liveRegion: true,
      label: context.l10n.notesCharacterCounterSemantics(currentText, maxText),
      child: ExcludeSemantics(
        child: Text(
          '$currentText/$maxText',
          style: theme.textTheme.bodySmall?.copyWith(
            color: atLimit
                ? theme.colorScheme.error
                : theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}
