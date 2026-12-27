import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import 'package:reintro_log/app/router.dart';

class ConsentLegalLinksText extends StatelessWidget {
  final TextStyle? style;

  const ConsentLegalLinksText({super.key, this.style});

  @override
  Widget build(BuildContext context) {
    final baseStyle = style ?? Theme.of(context).textTheme.bodyMedium;
    final linkStyle = baseStyle?.copyWith(
      color: Theme.of(context).colorScheme.primary,
      fontWeight: FontWeight.w700,
      decoration: TextDecoration.underline,
    );

    return Text.rich(
      TextSpan(
        style: baseStyle,
        children: [
          const TextSpan(text: 'I have read and agree to the '),
          WidgetSpan(
            alignment: PlaceholderAlignment.baseline,
            baseline: TextBaseline.alphabetic,
            child: _LegalLinkSpan(
              text: 'Terms of Service',
              style: linkStyle,
              onTap: () => context.pushNamed(legalTermsRouteName),
            ),
          ),
          const TextSpan(text: ' and '),
          WidgetSpan(
            alignment: PlaceholderAlignment.baseline,
            baseline: TextBaseline.alphabetic,
            child: _LegalLinkSpan(
              text: 'Privacy Policy',
              style: linkStyle,
              onTap: () => context.pushNamed(legalPrivacyRouteName),
            ),
          ),
          const TextSpan(text: '.'),
        ],
      ),
    );
  }
}

class _LegalLinkSpan extends StatelessWidget {
  final String text;
  final TextStyle? style;
  final VoidCallback onTap;

  const _LegalLinkSpan({
    required this.text,
    required this.style,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      link: true,
      label: text,
      child: InkWell(
        onTap: onTap,
        mouseCursor: SystemMouseCursors.click,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 2),
          child: ExcludeSemantics(child: Text(text, style: style)),
        ),
      ),
    );
  }
}
