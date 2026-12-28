import 'package:material_ui/material_ui.dart';
import 'package:reintro_log/core/l10n/domain_l10n.dart';
import 'package:reintro_log/core/widgets/confirm_dialog.dart';

Future<bool> confirmDeleteTrial(BuildContext context, String foodName) {
  final l10n = context.l10n;
  return confirmDestructiveAction(
    context,
    title: l10n.historyDeleteTrialConfirmTitle,
    message: l10n.historyDeleteTrialConfirmMessage(foodName),
  );
}
