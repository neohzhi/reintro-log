import 'package:material_ui/material_ui.dart';
import 'package:flutter/semantics.dart';

/// Speaks [text] through the active screen reader (TalkBack / VoiceOver).
///
/// Why this exists: when an action removes or replaces the control the person
/// just activated, the screen reader's *accessibility* focus has nowhere useful
/// to go, and the result is never read unless they swipe to find it.
/// Announcing it closes that gap.
///
/// Does nothing when [text] is blank or the platform doesn't support
/// announcements. Deferred to after the next frame so the announcement isn't
/// swallowed by the rebuild that renders the change.
void announce(BuildContext context, String text) {
  if (text.trim().isEmpty) return;

  // Read everything from `context` now; it may be gone by the next frame.
  if (!MediaQuery.supportsAnnounceOf(context)) return;
  final view = View.of(context);
  final direction = Directionality.of(context);

  WidgetsBinding.instance.addPostFrameCallback((_) {
    SemanticsService.sendAnnouncement(view, text, direction);
  });
}

/// After a failed submit we move *input* focus to the first invalid field, but
/// the screen reader's focus usually stays on the button just activated, so the
/// new error text is never read. This announces all [messages] together.
void announceValidationErrors(BuildContext context, Iterable<String> messages) {
  announce(context, messages.where((m) => m.trim().isNotEmpty).join(' '));
}
