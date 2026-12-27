import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:reintro_log/app/navigation_shell_provider.dart';
import 'package:reintro_log/app/theme/app_theme.dart';
import 'package:reintro_log/core/animation/motion.dart';

/// App-styled overflow ("more options") menu. Colors, shape, border and
/// positioning come from `AppTheme`'s `popupMenuTheme`; this adds what a theme
/// can't: the Reduced Motion-aware open/close animation, a required [tooltip]
/// (also the button's accessible name), and dismissal when the bottom-nav tab
/// changes.
///
/// The menu is a route on the tab's own navigator, below the bottom bar, so
/// tapping another tab never hits its barrier, and the tab stays alive
/// offstage with the menu still open. Like `ClearsSelectionOnTabChange`, this
/// listens to [activeShellBranchIndexProvider] (it fires for offstage tabs)
/// and closes the menu itself. Requires a `ProviderScope` ancestor.
class AppPopupMenuButton<T> extends ConsumerStatefulWidget {
  /// Accessible name of the trigger, e.g. 'More options for Almonds'.
  final String tooltip;
  final PopupMenuItemBuilder<T> itemBuilder;
  final PopupMenuItemSelected<T>? onSelected;
  final VoidCallback? onCanceled;
  final bool enabled;
  final IconData icon;

  const AppPopupMenuButton({
    super.key,
    required this.tooltip,
    required this.itemBuilder,
    this.onSelected,
    this.onCanceled,
    this.enabled = true,
    this.icon = Icons.more_vert,
  });

  @override
  ConsumerState<AppPopupMenuButton<T>> createState() =>
      _AppPopupMenuButtonState<T>();
}

class _AppPopupMenuButtonState<T> extends ConsumerState<AppPopupMenuButton<T>> {
  bool _isOpen = false;
  ProviderSubscription<int>? _branchSubscription;

  @override
  void initState() {
    super.initState();
    // listenManual (not ref.listen in build): keeps firing while this tab is
    // offstage and build doesn't run.
    _branchSubscription = ref.listenManual<int>(
      activeShellBranchIndexProvider,
      (previous, next) {
        if (previous != next) _dismissIfOpen();
      },
    );
  }

  @override
  void dispose() {
    _branchSubscription?.close();
    super.dispose();
  }

  void _dismissIfOpen() {
    if (!_isOpen || !mounted) return;
    // Cleared before popping: on an offstage tab the exit animation can't run
    // until the tab is shown again, and a second pop in the meantime would
    // remove the page underneath the menu instead.
    _isOpen = false;
    Navigator.maybeOf(context)?.pop();
  }

  @override
  Widget build(BuildContext context) {
    final reduceMotion = MediaQuery.disableAnimationsOf(context);

    return PopupMenuButton<T>(
      icon: Icon(widget.icon),
      tooltip: widget.tooltip,
      enabled: widget.enabled,
      onOpened: () => _isOpen = true,
      onSelected: (value) {
        _isOpen = false;
        widget.onSelected?.call(value);
      },
      onCanceled: () {
        _isOpen = false;
        widget.onCanceled?.call();
      },
      itemBuilder: widget.itemBuilder,
      constraints: const BoxConstraints(minWidth: 176, maxWidth: 280),
      popUpAnimationStyle: reduceMotion
          ? AnimationStyle.noAnimation
          : const AnimationStyle(
              duration: AppMotion.fast,
              reverseDuration: AppMotion.fast,
              curve: AppMotion.entranceCurve,
              reverseCurve: AppMotion.exitCurve,
            ),
    );
  }
}

/// A menu row: leading icon + label, at least 48dp tall.
///
/// A [destructive] row is red *and* carries its own icon, so the warning never
/// rests on color alone. Its red is [AppTheme.destructiveText], which stays
/// readable on the menu surface (the raw [AppTheme.destructive] does not).
PopupMenuItem<T> appMenuItem<T>({
  required T value,
  required String label,
  required IconData icon,
  bool destructive = false,
  bool enabled = true,
}) {
  return PopupMenuItem<T>(
    value: value,
    enabled: enabled,
    height: kMinInteractiveDimension,
    padding: const EdgeInsets.symmetric(horizontal: 16),
    child: _MenuItemContent(
      label: label,
      icon: icon,
      destructive: destructive,
      enabled: enabled,
    ),
  );
}

/// Hairline between groups; put one above a destructive row.
const PopupMenuEntry<Never> appMenuDivider = PopupMenuDivider(height: 9);

class _MenuItemContent extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool destructive;
  final bool enabled;

  const _MenuItemContent({
    required this.label,
    required this.icon,
    required this.destructive,
    required this.enabled,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final highContrast = MediaQuery.highContrastOf(context);

    // PopupMenuItem already resolves the label color (incl. disabled) into
    // DefaultTextStyle, so plain rows just reuse it; destructive rows swap in
    // the accessible red.
    Color color = destructive
        ? AppTheme.destructiveText(theme.brightness, highContrast: highContrast)
        : DefaultTextStyle.of(context).style.color ??
              theme.colorScheme.onSurface;
    if (destructive && !enabled) color = color.withValues(alpha: 0.38);

    return Row(
      children: [
        // Decorative: the label already names the action.
        ExcludeSemantics(child: Icon(icon, size: 20, color: color)),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            label,
            style: destructive ? TextStyle(color: color) : null,
          ),
        ),
      ],
    );
  }
}
