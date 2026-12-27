import 'package:material_ui/material_ui.dart';

import 'package:reintro_log/core/constants/ui_copy.dart';
import 'package:reintro_log/core/widgets/confirm_dialog.dart';

Future<bool> confirmDeleteTrial(BuildContext context, String foodName) {
  return confirmDestructiveAction(
    context,
    title: UiCopy.deleteThisTrialConfirmTitle,
    message:
        'Removes this $foodName trial and its check-ins. This can\'t be undone.',
  );
}
