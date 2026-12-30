import 'dart:math' as math;

import 'package:flutter/foundation.dart' show listEquals;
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

/// Theme-native Material 3 [NavigationBar] guarded against overflow, wrapping,
/// vertical clipping, and broken touch targets under narrow widths, large
/// system text scaling, bold text, long localized labels, RTL, high contrast,
/// reduced motion, and system gesture-bar insets.
///
/// Rather than disabling text scaling app-wide, label scaling is locally
/// bounded between [minLabelScale] and [maxLabelScale] using real text
/// measurement so labels honor the user's text scale as far as the tab width
/// allows. Any label that still exceeds its tab width at [minLabelScale] stays
/// visible on a single ellipsized line while keeping its full accessible name
/// and long-press tooltip.
class AppBottomNavBar extends StatefulWidget {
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

  /// Floor for adaptive label scale stepping so labels never shrink below
  /// normal readable size (unless the user's own system scale is below 1.0x).
  static const double minLabelScale = 1.0;

  /// Ceiling for nav-bar label scaling, matching Material 3's NavigationBar
  /// hierarchy cap.
  static const double maxLabelScale = 1.3;

  /// Base content height above bottom safe-area insets (well above 48dp).
  static const double baseHeight = 64.0;

  /// Default padding applied around each destination label so adjacent labels
  /// keep a horizontal gutter even on narrow 320dp screens.
  static const EdgeInsets defaultLabelPadding = EdgeInsets.fromLTRB(3, 4, 3, 0);

  static const double _labelFontSize = 12.0;
  static const double _indicatorHeight = 32.0;
  static const double _verticalClearance = 12.0;
  static const int _fitSearchSteps = 6;

  /// Computes the largest label scale cap in `[minLabelScale, maxLabelScale]`
  /// at which every string in [labels] fits on one line within [maxLabelWidth].
  ///
  /// Returns [minLabelScale] when even normal size overflows [maxLabelWidth] so
  /// labels stay visible and ellipsize cleanly on one line rather than hiding.
  static double computeLabelScaleCap({
    required BuildContext context,
    required List<String> labels,
    required double maxLabelWidth,
    required TextStyle style,
  }) {
    if (labels.isEmpty || !maxLabelWidth.isFinite) return maxLabelScale;
    if (maxLabelWidth <= 0) return minLabelScale;

    final userScaler = MediaQuery.textScalerOf(context);
    final direction = Directionality.of(context);
    final locale = Localizations.maybeLocaleOf(context);

    bool fitsAt(double cap) {
      final scaler = userScaler.clamp(maxScaleFactor: cap);
      for (final label in labels) {
        final painter = TextPainter(
          text: TextSpan(text: label, style: style),
          maxLines: 1,
          textDirection: direction,
          textScaler: scaler,
          locale: locale,
        )..layout(maxWidth: double.infinity);
        final width = painter.width.ceilToDouble();
        painter.dispose();
        if (width > maxLabelWidth) return false;
      }
      return true;
    }

    if (fitsAt(maxLabelScale)) return maxLabelScale;
    if (!fitsAt(minLabelScale)) return minLabelScale;

    // Text width grows monotonically with scale, so binary search is safe
    // (and also correct for Android 14+ non-linear font scaling).
    var low = minLabelScale;
    var high = maxLabelScale;
    for (var i = 0; i < _fitSearchSteps; i++) {
      final mid = (low + high) / 2;
      if (fitsAt(mid)) {
        low = mid;
      } else {
        high = mid;
      }
    }
    return low;
  }

  @override
  State<AppBottomNavBar> createState() => _AppBottomNavBarState();
}

class _AppBottomNavBarState extends State<AppBottomNavBar> {
  double? _cachedMaxLabelWidth;
  List<String>? _cachedLabels;
  TextScaler? _cachedScaler;
  bool? _cachedBoldText;
  TextDirection? _cachedDirection;
  Locale? _cachedLocale;
  TextStyle? _cachedStyle;
  EdgeInsets? _cachedLabelPadding;
  double? _cachedBaseHeight;

  double _cachedCap = AppBottomNavBar.maxLabelScale;
  double _cachedHeight = AppBottomNavBar.baseHeight;

  TextStyle _resolveFitStyle(BuildContext context) {
    final theme = Theme.of(context);
    final navTheme = NavigationBarTheme.of(context);
    final selectedStyle =
        navTheme.labelTextStyle?.resolve(const {WidgetState.selected}) ??
        const TextStyle(
          fontSize: AppBottomNavBar._labelFontSize,
          fontWeight: FontWeight.w700,
        );
    final baseStyle =
        theme.textTheme.bodyMedium ?? DefaultTextStyle.of(context).style;
    var resolved = baseStyle.merge(selectedStyle);
    if (MediaQuery.boldTextOf(context)) {
      resolved = resolved.merge(const TextStyle(fontWeight: FontWeight.bold));
    }
    return resolved;
  }

  double _measureMaxLineHeight({
    required List<String> labels,
    required TextStyle style,
    required TextScaler scaler,
    required TextDirection direction,
    required Locale? locale,
  }) {
    var maxHeight = 0.0;
    for (final sample in <String>[...labels, 'Ag\u6C49']) {
      final painter = TextPainter(
        text: TextSpan(text: sample, style: style),
        maxLines: 1,
        textDirection: direction,
        textScaler: scaler,
        locale: locale,
      )..layout(maxWidth: double.infinity);
      if (painter.height > maxHeight) {
        maxHeight = painter.height;
      }
      painter.dispose();
    }
    return maxHeight;
  }

  (double cap, double height, EdgeInsets labelPadding) _measureLayout(
    BuildContext context,
    double tabWidth,
  ) {
    final navTheme = NavigationBarTheme.of(context);
    final direction = Directionality.of(context);
    final labelPadding =
        (navTheme.labelPadding ?? AppBottomNavBar.defaultLabelPadding).resolve(
          direction,
        );
    final maxLabelWidth = math.max(0.0, tabWidth - labelPadding.horizontal);
    final labels = <String>[for (final d in widget.destinations) d.label];
    final scaler = MediaQuery.textScalerOf(context);
    final boldText = MediaQuery.boldTextOf(context);
    final locale = Localizations.maybeLocaleOf(context);
    final fitStyle = _resolveFitStyle(context);
    final baseHeight = math.max(
      kMinInteractiveDimension,
      navTheme.height ?? AppBottomNavBar.baseHeight,
    );

    if (_cachedMaxLabelWidth == maxLabelWidth &&
        listEquals(_cachedLabels, labels) &&
        _cachedScaler == scaler &&
        _cachedBoldText == boldText &&
        _cachedDirection == direction &&
        _cachedLocale == locale &&
        _cachedStyle == fitStyle &&
        _cachedLabelPadding == labelPadding &&
        _cachedBaseHeight == baseHeight) {
      return (_cachedCap, _cachedHeight, labelPadding);
    }

    final cap = AppBottomNavBar.computeLabelScaleCap(
      context: context,
      labels: labels,
      maxLabelWidth: maxLabelWidth,
      style: fitStyle,
    );
    final effectiveScaler = scaler.clamp(maxScaleFactor: cap);
    final lineHeight = _measureMaxLineHeight(
      labels: labels,
      style: fitStyle,
      scaler: effectiveScaler,
      direction: direction,
      locale: locale,
    );
    final requiredHeight =
        AppBottomNavBar._indicatorHeight +
        labelPadding.vertical +
        lineHeight +
        AppBottomNavBar._verticalClearance;
    final height = math.max(baseHeight, requiredHeight.ceilToDouble());

    _cachedMaxLabelWidth = maxLabelWidth;
    _cachedLabels = labels;
    _cachedScaler = scaler;
    _cachedBoldText = boldText;
    _cachedDirection = direction;
    _cachedLocale = locale;
    _cachedStyle = fitStyle;
    _cachedLabelPadding = labelPadding;
    _cachedBaseHeight = baseHeight;
    _cachedCap = cap;
    _cachedHeight = height;

    return (cap, height, labelPadding);
  }

  NavigationBarThemeData _effectiveNavBarTheme(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final navTheme = NavigationBarTheme.of(context);

    return navTheme.copyWith(
      backgroundColor: Colors.transparent,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      indicatorColor: navTheme.indicatorColor ?? colorScheme.primaryContainer,
      indicatorShape: navTheme.indicatorShape ?? const StadiumBorder(),
      iconTheme:
          navTheme.iconTheme ??
          WidgetStateProperty.resolveWith(
            (states) => IconThemeData(
              size: 24,
              color: states.contains(WidgetState.selected)
                  ? colorScheme.onPrimaryContainer
                  : colorScheme.onSurfaceVariant,
            ),
          ),
      labelTextStyle:
          navTheme.labelTextStyle ??
          WidgetStateProperty.resolveWith(
            (states) => TextStyle(
              fontSize: AppBottomNavBar._labelFontSize,
              fontWeight: FontWeight.w700,
              color: states.contains(WidgetState.selected)
                  ? colorScheme.primary
                  : colorScheme.onSurfaceVariant,
            ),
          ),
      overlayColor:
          navTheme.overlayColor ??
          WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.pressed)) {
              return colorScheme.primary.withValues(alpha: 0.12);
            }
            if (states.contains(WidgetState.hovered) ||
                states.contains(WidgetState.focused)) {
              return colorScheme.primary.withValues(alpha: 0.08);
            }
            return null;
          }),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final navTheme = NavigationBarTheme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final media = MediaQuery.of(context);
    final highContrast = MediaQuery.highContrastOf(context);
    final disableAnimations = MediaQuery.disableAnimationsOf(context);

    // Preserve bottom gesture-bar clearance while a soft keyboard consumes
    // MediaQuery.padding.bottom, without ignoring explicit padding-only setups.
    final maintainBottomViewPadding =
        media.viewInsets.bottom > 0 &&
        media.viewPadding.bottom > media.padding.bottom;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: navTheme.backgroundColor ?? colorScheme.surface,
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
      child: MediaQuery.removePadding(
        context: context,
        removeTop: true,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final availableWidth = math.max(
              0.0,
              constraints.maxWidth - media.padding.horizontal,
            );
            final tabWidth = availableWidth / widget.destinations.length;
            final (cap, height, labelPadding) = _measureLayout(
              context,
              tabWidth,
            );
            final effectiveTheme = _effectiveNavBarTheme(context);

            return MediaQuery.withClampedTextScaling(
              maxScaleFactor: cap,
              child: NavigationBarTheme(
                data: effectiveTheme,
                child: NavigationBar(
                  height: height,
                  labelPadding: labelPadding,
                  selectedIndex: widget.selectedIndex,
                  onDestinationSelected: widget.onDestinationSelected,
                  labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
                  backgroundColor: Colors.transparent,
                  surfaceTintColor: Colors.transparent,
                  elevation: 0,
                  indicatorColor: effectiveTheme.indicatorColor,
                  indicatorShape: effectiveTheme.indicatorShape,
                  overlayColor: effectiveTheme.overlayColor,
                  maintainBottomViewPadding: maintainBottomViewPadding,
                  animationDuration: disableAnimations ? Duration.zero : null,
                  destinations: [
                    for (final d in widget.destinations)
                      DefaultTextStyle.merge(
                        maxLines: 1,
                        softWrap: false,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.center,
                        child: NavigationDestination(
                          icon: Icon(d.icon),
                          selectedIcon: Icon(d.selectedIcon),
                          label: d.label,
                          tooltip: d.tooltip ?? d.label,
                        ),
                      ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
