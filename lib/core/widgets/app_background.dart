import 'package:material_ui/material_ui.dart';

class AppBackground extends StatelessWidget {
  final Widget child;

  const AppBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final baseGradient = isDark
        ? const [
            Color(0xFF0B1410),
            Color(0xFF0F1C16),
          ]
        : const [
            Color(0xFFF5FAF7),
            Color(0xFFEBF4EE),
          ];

    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: baseGradient,
        ),
      ),
      child: child,
    );
  }
}
