import 'package:material_ui/material_ui.dart';
import 'package:cupertino_ui/cupertino_ui.dart';

import 'package:reintro_log/domain/entities/wellness_checkin.dart';

class AppTheme {
  static const _seed = Color(0xFF1F7A54);

  /// Corner radii by component role so hero cards, standard cards, and controls
  /// have distinct visual hierarchy.
  static const double radiusHero = 20;
  static const double radiusCard = 16;
  static const double radiusControl = 12;

  static const destructive = Color(0xFFDC3545);
  static const warning = Color(0xFFB8860B);

  /// Accessible text color for [warning] status labels on tinted backgrounds,
  /// meeting >= 4.5:1 contrast in light, dark, and high-contrast modes.
  static Color warningText(Brightness brightness, {bool highContrast = false}) {
    if (brightness == Brightness.light) {
      return highContrast ? const Color(0xFF5C3D00) : const Color(0xFF7A5500);
    }
    return highContrast ? const Color(0xFFF5D576) : const Color(0xFFE5B842);
  }

  /// Accessible text/icon color for [destructive] labels on dark or light
  /// surfaces. Raw [destructive] is ~3:1 on a dark popup surface, below the
  /// 4.5:1 needed for body-size text; this meets it in light, dark, and
  /// high-contrast modes.
  static Color destructiveText(
    Brightness brightness, {
    bool highContrast = false,
  }) {
    if (brightness == Brightness.light) {
      return highContrast ? const Color(0xFF8C1018) : const Color(0xFFB3202E);
    }
    return highContrast ? const Color(0xFFFFB3BA) : const Color(0xFFFF8A94);
  }

  // Emerald for the "Successful" status, distinct from `primary` (buttons, nav)
  // so a status badge isn't mistaken for a button. Fixed across light and dark.
  static const success = Color(0xFF10B981);

  static Color moodColor(ColorScheme colorScheme, CheckInMood mood) {
    switch (mood) {
      case CheckInMood.good:
        return colorScheme.primary;
      case CheckInMood.notSure:
        return warning;
      case CheckInMood.bad:
        return destructive;
    }
  }

  /// Accessible text color for [mood], darkening/lightening [warning] and
  /// [destructive] as text.
  static Color moodTextColor(
    Brightness brightness,
    ColorScheme colorScheme,
    CheckInMood mood, {
    bool highContrast = false,
  }) {
    if (mood == CheckInMood.notSure) {
      return warningText(brightness, highContrast: highContrast);
    }
    if (mood == CheckInMood.bad) {
      return destructiveText(brightness, highContrast: highContrast);
    }
    return moodColor(colorScheme, mood);
  }

  static final ThemeData _lightStandard = _base(
    Brightness.light,
    highContrast: false,
  );
  static final ThemeData _lightHighContrast = _base(
    Brightness.light,
    highContrast: true,
  );
  static final ThemeData _darkStandard = _base(
    Brightness.dark,
    highContrast: false,
  );
  static final ThemeData _darkHighContrast = _base(
    Brightness.dark,
    highContrast: true,
  );

  static ThemeData light({bool highContrast = false}) =>
      highContrast ? _lightHighContrast : _lightStandard;

  static ThemeData dark({bool highContrast = false}) =>
      highContrast ? _darkHighContrast : _darkStandard;

  static ThemeData _base(Brightness brightness, {required bool highContrast}) {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: _seed,
      brightness: brightness,
      contrastLevel: highContrast ? 1.0 : 0.0,
      error: destructive,
      onError: Colors.white,
    );

    final base = ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      visualDensity: VisualDensity.standard,
      materialTapTargetSize: MaterialTapTargetSize.padded,
      splashFactory: InkSparkle.splashFactory,
    );

    final textTheme = base.textTheme.copyWith(
      headlineMedium: base.textTheme.headlineMedium?.copyWith(
        fontWeight: FontWeight.w700,
        letterSpacing: -0.5,
      ),
      headlineSmall: base.textTheme.headlineSmall?.copyWith(
        fontWeight: FontWeight.w700,
        letterSpacing: -0.3,
      ),
      titleLarge: base.textTheme.titleLarge?.copyWith(
        fontWeight: FontWeight.w700,
      ),
      titleMedium: base.textTheme.titleMedium?.copyWith(
        fontWeight: FontWeight.w600,
      ),
      labelLarge: base.textTheme.labelLarge?.copyWith(
        fontWeight: FontWeight.w700,
      ),
      bodyLarge: base.textTheme.bodyLarge?.copyWith(height: 1.35),
      bodyMedium: base.textTheme.bodyMedium?.copyWith(height: 1.35),
    );

    return base.copyWith(
      textTheme: textTheme,

      scaffoldBackgroundColor: Colors.transparent,
      canvasColor: colorScheme.surface,

      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.android: PredictiveBackPageTransitionsBuilder(),
          TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
          TargetPlatform.linux: FadeForwardsPageTransitionsBuilder(),
          TargetPlatform.macOS: CupertinoPageTransitionsBuilder(),
          TargetPlatform.windows: FadeForwardsPageTransitionsBuilder(),
        },
      ),
      dividerColor: colorScheme.outlineVariant.withValues(alpha: 0.4),
      splashColor: colorScheme.primary.withValues(alpha: 0.08),
      highlightColor: colorScheme.primary.withValues(alpha: 0.04),
      // Buttons are 56dp tall with a 64dp minimum width and otherwise size to
      // their label. Full-width buttons opt in themselves; an infinite minimum
      // width made every button greedy and overflowed Rows.
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(64, 56),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          backgroundColor: colorScheme.primary,
          foregroundColor: colorScheme.onPrimary,
          disabledBackgroundColor: colorScheme.onSurface.withValues(
            alpha: 0.12,
          ),
          disabledForegroundColor: colorScheme.onSurface.withValues(
            alpha: 0.38,
          ),
          elevation: 0,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(64, 56),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          foregroundColor: colorScheme.primary,
          side: BorderSide(color: colorScheme.primary.withValues(alpha: 0.5)),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: colorScheme.primary,
          textStyle: const TextStyle(fontWeight: FontWeight.w700),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        color: colorScheme.surface,
        surfaceTintColor: Colors.transparent,
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusCard),
          side: highContrast
              ? BorderSide(color: colorScheme.outline, width: 1.5)
              // Dark mode uses a faint white hairline; a grey outline would
              // look flat against a near-black card.
              : brightness == Brightness.dark
              ? BorderSide(color: Colors.white.withValues(alpha: 0.08))
              : BorderSide(
                  color: colorScheme.outlineVariant.withValues(alpha: 0.6),
                ),
        ),
      ),
      // Matches AppSnackBar, so any stray SnackBar still looks like the app's.
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: colorScheme.inverseSurface,
        contentTextStyle: textTheme.bodyMedium?.copyWith(
          color: colorScheme.onInverseSurface,
        ),
        actionTextColor: colorScheme.inversePrimary,
        closeIconColor: colorScheme.onInverseSurface,
        elevation: 4,
        insetPadding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusCard),
        ),
      ),
      listTileTheme: ListTileThemeData(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16),
      ),
      appBarTheme: AppBarTheme(
        centerTitle: true,
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        foregroundColor: colorScheme.onSurface,
        titleTextStyle: textTheme.headlineSmall?.copyWith(
          color: colorScheme.onSurface,
          fontWeight: FontWeight.w800,
          fontSize: 20,
        ),
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
        elevation: 2,
        extendedTextStyle: const TextStyle(fontWeight: FontWeight.w700),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: Color.alphaBlend(
          colorScheme.primary.withValues(alpha: 0.06),
          colorScheme.surface.withValues(alpha: 0.6),
        ),
        selectedColor: colorScheme.primary.withValues(alpha: 0.18),
        surfaceTintColor: Colors.transparent,
        labelStyle: TextStyle(
          color: colorScheme.onSurface,
          fontWeight: FontWeight.w600,
        ),
        secondarySelectedColor: colorScheme.primary.withValues(alpha: 0.18),
        showCheckmark: false,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(999),
          side: BorderSide(
            color: colorScheme.outlineVariant.withValues(alpha: 0.5),
          ),
        ),
      ),
      popupMenuTheme: PopupMenuThemeData(
        // Opaque (the scaffold is transparent, so text over content behind a
        // translucent menu would be unreadable). Same faint primary tint the
        // dialogs and sheets use, so menus read as part of the same family.
        color: Color.alphaBlend(
          colorScheme.primary.withValues(alpha: 0.06),
          colorScheme.surfaceContainerHigh,
        ),
        surfaceTintColor: Colors.transparent,
        shadowColor: Colors.black,
        elevation: 8,
        // The border carries the edge in dark mode, where shadows disappear.
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusCard),
          side: highContrast
              ? BorderSide(color: colorScheme.outline, width: 1.5)
              : brightness == Brightness.dark
              ? BorderSide(color: Colors.white.withValues(alpha: 0.10))
              : BorderSide(
                  color: colorScheme.outlineVariant.withValues(alpha: 0.6),
                ),
        ),
        // Opens below the trigger like a dropdown instead of covering it.
        position: PopupMenuPosition.under,
        menuPadding: const EdgeInsets.symmetric(vertical: 8),
        labelTextStyle: WidgetStateProperty.resolveWith(
          (states) => textTheme.bodyLarge?.copyWith(
            fontWeight: FontWeight.w600,
            color: states.contains(WidgetState.disabled)
                ? colorScheme.onSurface.withValues(alpha: 0.38)
                : colorScheme.onSurface,
          ),
        ),
        iconColor: colorScheme.onSurfaceVariant,
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: Color.alphaBlend(
          colorScheme.primary.withValues(alpha: 0.04),
          colorScheme.surface.withValues(
            alpha: brightness == Brightness.dark ? 0.96 : 0.98,
          ),
        ),
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: Color.alphaBlend(
          colorScheme.primary.withValues(alpha: 0.04),
          colorScheme.surface.withValues(
            alpha: brightness == Brightness.dark ? 0.94 : 0.97,
          ),
        ),
        surfaceTintColor: Colors.transparent,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Color.alphaBlend(
          colorScheme.primary.withValues(alpha: 0.05),
          colorScheme.surface.withValues(alpha: 0.6),
        ),
        hintStyle: TextStyle(
          color: highContrast
              ? colorScheme.onSurfaceVariant
              : colorScheme.onSurfaceVariant.withValues(alpha: 0.6),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(
            color: colorScheme.outlineVariant.withValues(alpha: 0.5),
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(
            color: colorScheme.outlineVariant.withValues(alpha: 0.5),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: colorScheme.primary, width: 1.5),
        ),
        // Without these, the error state falls back to a sharp 4px border and a
        // thin 12sp label that clips to one line. Bold with room to wrap keeps
        // duplicate-name messages readable.
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: colorScheme.error, width: 1.5),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: colorScheme.error, width: 2),
        ),
        errorMaxLines: 2,
        errorStyle: TextStyle(
          color: colorScheme.error,
          fontWeight: FontWeight.w700,
          fontSize: 13,
          height: 1.3,
        ),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? colorScheme.primary
              : null,
        ),
        trackColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? colorScheme.primary.withValues(alpha: 0.5)
              : null,
        ),
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: colorScheme.primary,
      ),
      tabBarTheme: TabBarThemeData(
        labelColor: colorScheme.primary,
        unselectedLabelColor: colorScheme.onSurfaceVariant,
        indicatorColor: colorScheme.primary,
        labelStyle: const TextStyle(fontWeight: FontWeight.w700),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: colorScheme.surface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        indicatorColor: colorScheme.primaryContainer,
        indicatorShape: const StadiumBorder(),
        labelPadding: const EdgeInsets.fromLTRB(3, 4, 3, 0),
        iconTheme: WidgetStateProperty.resolveWith(
          (states) => IconThemeData(
            size: 24,
            color: states.contains(WidgetState.selected)
                ? colorScheme.onPrimaryContainer
                : colorScheme.onSurfaceVariant,
          ),
        ),
        labelTextStyle: WidgetStateProperty.resolveWith(
          (states) => TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: states.contains(WidgetState.selected)
                ? colorScheme.primary
                : colorScheme.onSurfaceVariant,
          ),
        ),
        overlayColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.pressed)) {
            return colorScheme.primary.withValues(alpha: 0.12);
          }
          if (states.contains(WidgetState.hovered) ||
              states.contains(WidgetState.focused)) {
            return colorScheme.primary.withValues(alpha: 0.08);
          }
          return null;
        }),
      ),
    );
  }
}
