import 'package:material_ui/material_ui.dart';

/// Bottom clearance for scrollable bodies under a [FloatingActionButton] so the
/// last item isn't hidden: 88 = FAB height (56) + 32 spacing, on top of the
/// safe-area inset.
const double kFabScrollClearance = 88;

/// Bottom padding for a scrollable body on a screen with a FAB, covering the
/// FAB and the safe-area inset. Add [extra] for more room.
double fabScrollClearance(BuildContext context, {double extra = 0}) {
  return kFabScrollClearance + extra + MediaQuery.paddingOf(context).bottom;
}
