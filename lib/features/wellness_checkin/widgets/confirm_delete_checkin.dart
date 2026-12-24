import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/confirm_dialog.dart';

Future<bool> confirmDeleteCheckIn(BuildContext context) {
  return confirmDestructiveAction(
    context,
    title: 'Delete this check-in?',
    message: 'This action cannot be undone.',
  );
}
