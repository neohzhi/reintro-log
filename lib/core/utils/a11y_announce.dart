import 'package:material_ui/material_ui.dart';
import 'package:flutter/semantics.dart';

/// Speaks [messages] through the active screen reader (TalkBack / VoiceOver).
///
/// Why this exists: after a failed submit we move *input* focus to the first
/// invalid field, but a screen reader's *accessibility* focus usually stays on
/// the button that was just activated. The newly shown error text is never
/// read unless the user swipes back to it. Announcing it closes that gap.
///
/// Does nothing when [messages] is empty or the platform doesn't support
/// announcements. Deferred to after the next frame so the announcement isn't
/// swallowed by the rebuild that renders the error text.
void announceValidationErrors(BuildContext context, Iterable<String> messages) {
  final text = messages.where((m) => m.trim().isNotEmpty).join(' ');
  if (text.isEmpty) return;

  // Read everything from `context` now; it may be gone by the next frame.
  if (!MediaQuery.supportsAnnounceOf(context)) return;
  final view = View.of(context);
  final direction = Directionality.of(context);

  WidgetsBinding.instance.addPostFrameCallback((_) {
    SemanticsService.sendAnnouncement(view, text, direction);
  });
}
