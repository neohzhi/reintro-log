import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reintro_log/app/router.dart';
import 'package:reintro_log/core/l10n/domain_l10n.dart';

/// Dedicated >=48dp interactive rows linking to Terms of Service and Privacy
/// Policy, placed below the agreement checkbox for clear touch separation.
class ConsentLegalLinkRows extends StatelessWidget {
  const ConsentLegalLinkRows({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        _LegalLinkRow(
          icon: Icons.description_outlined,
          label: l10n.aboutTermsNavTitle,
          onTap: () => context.pushNamed(legalTermsRouteName),
        ),
        const Divider(height: 1, indent: 16, endIndent: 16),
        _LegalLinkRow(
          icon: Icons.privacy_tip_outlined,
          label: l10n.aboutPrivacyNavTitle,
          onTap: () => context.pushNamed(legalPrivacyRouteName),
        ),
      ],
    );
  }
}

class _LegalLinkRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _LegalLinkRow({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final textTheme = theme.textTheme;

    return Semantics(
      link: true,
      button: true,
      label: label,
      child: InkWell(
        onTap: onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 48),
          child: Padding(
            padding: const EdgeInsetsDirectional.symmetric(
              horizontal: 16,
              vertical: 12,
            ),
            child: ExcludeSemantics(
              child: Row(
                children: [
                  Icon(icon, size: 20, color: colorScheme.primary),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      label,
                      style: textTheme.bodyMedium?.copyWith(
                        color: colorScheme.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  Icon(
                    Icons.chevron_right,
                    size: 20,
                    color: colorScheme.onSurfaceVariant,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
