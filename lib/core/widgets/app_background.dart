import 'package:material_ui/material_ui.dart';

class AppBackground extends StatelessWidget {
  final Widget child;

  const AppBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final baseGradient = isDark
        ? const [
            Color(0xFF0B1611),
            Color(0xFF0E2019),
            Color(0xFF0A1512),
          ]
        : const [
            Color(0xFFF3FAF5),
            Color(0xFFE6F3EA),
            Color(0xFFDCEFE3),
          ];

    final blobPrimary =
        (isDark ? const Color(0xFF2E9E6B) : const Color(0xFF6FCF97))
            .withValues(alpha: isDark ? 0.28 : 0.35);
    final blobSecondary =
        (isDark ? const Color(0xFF1B4D3E) : const Color(0xFFBFE6CF))
            .withValues(alpha: isDark ? 0.30 : 0.45);

    return Stack(
      fit: StackFit.expand,
      children: [
        RepaintBoundary(
          child: Stack(
            fit: StackFit.expand,
            children: [
              DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: baseGradient,
                  ),
                ),
              ),
              Positioned(
                top: -120,
                right: -80,
                child: _Blob(diameter: 340, color: blobPrimary),
              ),
              Positioned(
                bottom: -140,
                left: -100,
                child: _Blob(diameter: 380, color: blobSecondary),
              ),
              Positioned(
                top: 260,
                left: -60,
                child: _Blob(
                    diameter: 220, color: blobPrimary.withValues(alpha: 0.18)),
              ),
            ],
          ),
        ),
        child,
      ],
    );
  }
}

class _Blob extends StatelessWidget {
  final double diameter;
  final Color color;

  const _Blob({required this.diameter, required this.color});

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Container(
        width: diameter,
        height: diameter,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(
            colors: [color, color.withValues(alpha: 0)],
          ),
        ),
      ),
    );
  }
}
