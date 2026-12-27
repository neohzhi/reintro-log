import 'package:material_ui/material_ui.dart';

import 'package:reintro_log/app/theme/app_theme.dart';

/// Compact [FilledButton] style for a dialog's primary action. The global
/// filled style is a 56dp CTA, too tall beside TextButtons: three actions no
/// longer fit one row and AlertDialog stacks them vertically.
ButtonStyle compactDialogFilledButtonStyle(BuildContext context) {
  return FilledButton.styleFrom(
    minimumSize: const Size(64, 40),
    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
    textStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppTheme.radiusControl),
    ),
  );
}

/// Tighter `actionsPadding` for compact dialogs; AlertDialog's default adds an
/// oversized gap above the actions.
const compactDialogActionsPadding = EdgeInsets.fromLTRB(20, 4, 20, 16);
