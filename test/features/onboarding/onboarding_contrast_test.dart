import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:reintro_log/app/theme/app_theme.dart';

/// WCAG 2.x contrast ratio between two opaque colors.
double _contrast(Color a, Color b) {
  double lum(Color c) {
    double ch(double v) => v <= 0.03928
        ? v / 12.92
        : math.pow((v + 0.055) / 1.055, 2.4).toDouble();
    return 0.2126 * ch(c.r) + 0.7152 * ch(c.g) + 0.0722 * ch(c.b);
  }

  final l1 = lum(a);
  final l2 = lum(b);
  return (math.max(l1, l2) + 0.05) / (math.min(l1, l2) + 0.05);
}

/// Colors used by the tour previews and the legal screens, checked in every
/// theme variant against the card surface they are drawn on: 4.5:1 for text,
/// 3:1 for icons and bars.
void main() {
  final themes = <String, ThemeData>{
    'light': AppTheme.light(),
    'dark': AppTheme.dark(),
    'light high contrast': AppTheme.light(highContrast: true),
    'dark high contrast': AppTheme.dark(highContrast: true),
  };

  for (final entry in themes.entries) {
    test('contrast is sufficient: ${entry.key}', () {
      final theme = entry.value;
      final scheme = theme.colorScheme;
      final card = theme.cardTheme.color ?? scheme.surface;

      expect(
        _contrast(scheme.onPrimary, scheme.primary),
        greaterThanOrEqualTo(4.5),
        reason: 'SAMPLE tag text',
      );
      expect(
        _contrast(scheme.onSurface, card),
        greaterThanOrEqualTo(4.5),
        reason: 'primary text on cards',
      );
      expect(
        _contrast(scheme.onSurfaceVariant, card),
        greaterThanOrEqualTo(4.5),
        reason: 'secondary text on cards',
      );
      expect(
        _contrast(scheme.primary, card),
        greaterThanOrEqualTo(3.0),
        reason: 'primary icons on cards',
      );
      expect(
        _contrast(AppTheme.warning, card),
        greaterThanOrEqualTo(3.0),
        reason: 'warning bars on cards',
      );
    });
  }
}
