import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import 'package:reintro_log/core/constants/ui_copy.dart';
import 'package:reintro_log/domain/entities/wellness_checkin.dart';

/// Optional personal notes box shared by the check-in sheet and edit dialog.
///
/// Grows from [minLines] up to [maxLines], then scrolls internally so the
/// Save action never gets pushed off screen. Input is capped at
/// [WellnessCheckIn.maxNoteLength] characters (an emoji counts as one), and
/// the counter only appears once the limit is near.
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
        labelText: UiCopy.checkInNotesLabel,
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
    final atLimit = currentLength >= maxLength;
    return Semantics(
      liveRegion: true,
      child: Text(
        '$currentLength/$maxLength',
        style: theme.textTheme.bodySmall?.copyWith(
          color: atLimit
              ? theme.colorScheme.error
              : theme.colorScheme.onSurfaceVariant,
        ),
      ),
    );
  }
}
