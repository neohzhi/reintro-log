import 'package:material_ui/material_ui.dart';

import 'package:reintro_log/core/widgets/confirm_dialog.dart';

Future<bool> confirmDeleteFood(BuildContext context, String foodName) {
  return confirmDestructiveAction(
    context,
    title: 'Delete "$foodName"?',
    message: 'Removes it from your Food Vault. Trial history is kept.',
  );
}
