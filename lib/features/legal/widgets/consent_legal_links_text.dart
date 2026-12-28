import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reintro_log/app/router.dart';
import 'package:reintro_log/core/l10n/domain_l10n.dart';

class ConsentLegalLinksText extends StatelessWidget {
  final TextStyle? style;

  const ConsentLegalLinksText({super.key, this.style});

  static const _termsToken = '__REINTRO_TERMS__';
  static const _privacyToken = '__REINTRO_PRIVACY__';

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final baseStyle = style ?? Theme.of(context).textTheme.bodyMedium;
    final linkStyle = baseStyle?.copyWith(
      color: Theme.of(context).colorScheme.primary,
      fontWeight: FontWeight.w700,
      decoration: TextDecoration.underline,
    );

    final template = l10n.consentAgreementTemplate(_termsToken, _privacyToken);
    final spans = <InlineSpan>[];
    final tokenPattern = RegExp('($_termsToken|$_privacyToken)');
    var cursor = 0;

    for (final match in tokenPattern.allMatches(template)) {
      if (match.start > cursor) {
        spans.add(TextSpan(text: template.substring(cursor, match.start)));
      }
      final token = match.group(0);
      if (token == _termsToken) {
        spans.add(
          WidgetSpan(
            alignment: PlaceholderAlignment.baseline,
            baseline: TextBaseline.alphabetic,
            child: _LegalLinkSpan(
              text: l10n.aboutTermsNavTitle,
              style: linkStyle,
              onTap: () => context.pushNamed(legalTermsRouteName),
            ),
          ),
        );
      } else if (token == _privacyToken) {
        spans.add(
          WidgetSpan(
            alignment: PlaceholderAlignment.baseline,
            baseline: TextBaseline.alphabetic,
            child: _LegalLinkSpan(
              text: l10n.aboutPrivacyNavTitle,
              style: linkStyle,
              onTap: () => context.pushNamed(legalPrivacyRouteName),
            ),
          ),
        );
      }
      cursor = match.end;
    }
    if (cursor < template.length) {
      spans.add(TextSpan(text: template.substring(cursor)));
    }

    return Text.rich(TextSpan(style: baseStyle, children: spans));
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
          padding: const EdgeInsetsDirectional.symmetric(
            vertical: 4,
            horizontal: 2,
          ),
          child: ExcludeSemantics(child: Text(text, style: style)),
        ),
      ),
    );
  }
}
