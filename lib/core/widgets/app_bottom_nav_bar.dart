import 'dart:ui' show SemanticsRole;

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:material_ui/material_ui.dart';

/// Destination descriptor for [AppBottomNavBar].
class AppBottomNavDestination {
  final IconData icon;
  final IconData selectedIcon;
  final String label;
  final String? tooltip;

  const AppBottomNavDestination({
    required this.icon,
    required this.selectedIcon,
    required this.label,
    this.tooltip,
  });
}

/// Theme-native Material 3 bottom navigation bar designed to stay legible and
/// overflow-free across narrow viewports, long localized labels, RTL layouts,
/// bold text, system gesture-bar insets, and large text scales.
///
/// Labels honor the user's [TextScaler] locally up to [maxLabelScale], stay on
/// a single ellipsized line with horizontal breathing room, and let the bar
/// grow vertically to match the rendered line box instead of clipping. Long
/// pressing any destination shows a full-label [Tooltip] at the user's ambient
/// text scale, and screen readers always receive the full untruncated label
/// plus tab position without duplication.
class AppBottomNavBar extends StatelessWidget {
  final List<AppBottomNavDestination> destinations;
  final int selectedIndex;
  final ValueChanged<int> onDestinationSelected;

  const AppBottomNavBar({
    super.key,
    required this.destinations,
    required this.selectedIndex,
    required this.onDestinationSelected,
  }) : assert(destinations.length >= 2),
       assert(0 <= selectedIndex && selectedIndex < destinations.length);

  /// Minimum height of the interactive navigation row above bottom safe-area
  /// insets. Always exceeds the 48dp minimum touch target height.
  static const double minBarHeight = 64;

  /// Upper bound for local label scaling inside the bar so labels remain
  /// legible and responsive to accessibility settings without breaking chrome.
  static const double maxLabelScale = 1.3;

  /// Lower bound for local label scaling so labels never shrink unreadably.
  static const double minLabelScale = 0.85;

  static const double _indicatorMaxWidth = 64;
  static const double _indicatorHeight = 32;
  static const double _defaultIconSize = 24;
  static const double _defaultLabelFontSize = 12;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final navTheme = NavigationBarTheme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final highContrast = MediaQuery.highContrastOf(context);
    final disableAnimations = MediaQuery.disableAnimationsOf(context);

    final backgroundColor = navTheme.backgroundColor ?? colorScheme.surface;
    final indicatorColor =
        navTheme.indicatorColor ?? colorScheme.primaryContainer;
    final indicatorShape = navTheme.indicatorShape ?? const StadiumBorder();

    return DecoratedBox(
      decoration: BoxDecoration(
        color: backgroundColor,
        border: Border(
          top: BorderSide(
            color: highContrast
                ? colorScheme.outline
                : colorScheme.outlineVariant.withValues(alpha: 0.4),
            width: highContrast ? 1.5 : 1.0,
          ),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.16 : 0.04),
            blurRadius: 16,
            offset: const Offset(0, -3),
          ),
        ],
      ),
      child: Material(
        type: MaterialType.transparency,
        child: SafeArea(
          top: false,
          child: Semantics(
            role: SemanticsRole.tabBar,
            explicitChildNodes: true,
            container: true,
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: minBarHeight),
              child: IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (var i = 0; i < destinations.length; i++)
                      Expanded(
                        child: _NavBarDestinationTile(
                          destination: destinations[i],
                          index: i,
                          totalCount: destinations.length,
                          isSelected: i == selectedIndex,
                          indicatorColor: indicatorColor,
                          indicatorShape: indicatorShape,
                          navTheme: navTheme,
                          colorScheme: colorScheme,
                          disableAnimations: disableAnimations,
                          onTap: () => onDestinationSelected(i),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _NavBarDestinationTile extends StatelessWidget {
  final AppBottomNavDestination destination;
  final int index;
  final int totalCount;
  final bool isSelected;
  final Color indicatorColor;
  final ShapeBorder indicatorShape;
  final NavigationBarThemeData navTheme;
  final ColorScheme colorScheme;
  final bool disableAnimations;
  final VoidCallback onTap;

  const _NavBarDestinationTile({
    required this.destination,
    required this.index,
    required this.totalCount,
    required this.isSelected,
    required this.indicatorColor,
    required this.indicatorShape,
    required this.navTheme,
    required this.colorScheme,
    required this.disableAnimations,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final states = isSelected ? const {WidgetState.selected} : const <WidgetState>{};

    final resolvedIconTheme = navTheme.iconTheme?.resolve(states);
    final iconColor =
        resolvedIconTheme?.color ??
        (isSelected
            ? colorScheme.onPrimaryContainer
            : colorScheme.onSurfaceVariant);
    final iconSize =
        resolvedIconTheme?.size ?? AppBottomNavBar._defaultIconSize;

    final resolvedLabelStyle =
        navTheme.labelTextStyle?.resolve(states) ??
        TextStyle(
          fontSize: AppBottomNavBar._defaultLabelFontSize,
          fontWeight: FontWeight.w700,
          color: isSelected
              ? colorScheme.primary
              : colorScheme.onSurfaceVariant,
        );

    final tooltipMessage = destination.tooltip ?? destination.label;
    final tabPositionLabel = kIsWeb
        ? null
        : MaterialLocalizations.of(context).tabLabel(
            tabIndex: index + 1,
            tabCount: totalCount,
          );

    return MergeSemantics(
      child: Semantics(
        role: SemanticsRole.tab,
        selected: isSelected,
        button: true,
        enabled: true,
        label: destination.label,
        child: Semantics(
          label: tabPositionLabel,
          child: Tooltip(
            message: tooltipMessage,
            verticalOffset: 42,
            excludeFromSemantics: true,
            preferBelow: false,
            child: InkWell(
              onTap: onTap,
              splashColor: colorScheme.primary.withValues(alpha: 0.12),
              highlightColor: colorScheme.primary.withValues(alpha: 0.06),
              hoverColor: colorScheme.primary.withValues(alpha: 0.06),
              focusColor: colorScheme.primary.withValues(alpha: 0.12),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ExcludeSemantics(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(
                          maxWidth: AppBottomNavBar._indicatorMaxWidth,
                          minHeight: AppBottomNavBar._indicatorHeight,
                          maxHeight: AppBottomNavBar._indicatorHeight,
                        ),
                        child: AnimatedContainer(
                          duration: disableAnimations
                              ? Duration.zero
                              : const Duration(milliseconds: 200),
                          curve: Curves.easeOutCubic,
                          width: double.infinity,
                          height: AppBottomNavBar._indicatorHeight,
                          decoration: ShapeDecoration(
                            shape: indicatorShape,
                            color: isSelected
                                ? indicatorColor
                                : Colors.transparent,
                          ),
                          alignment: Alignment.center,
                          child: Icon(
                            isSelected
                                ? destination.selectedIcon
                                : destination.icon,
                            size: iconSize,
                            color: iconColor,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 4),
                    ExcludeSemantics(
                      child: MediaQuery.withClampedTextScaling(
                        minScaleFactor: AppBottomNavBar.minLabelScale,
                        maxScaleFactor: AppBottomNavBar.maxLabelScale,
                        child: Text(
                          destination.label,
                          style: resolvedLabelStyle,
                          maxLines: 1,
                          softWrap: false,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
