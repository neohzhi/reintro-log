import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reintro_log/core/constants/legal_copy.dart';
import 'package:reintro_log/core/l10n/domain_l10n.dart';
import 'package:reintro_log/core/utils/display_format_utils.dart';
import 'package:reintro_log/core/widgets/app_snack_bar.dart';
import 'package:reintro_log/core/widgets/semantic_heading.dart';
import 'package:reintro_log/features/legal/localized_legal_content.dart';
import 'package:reintro_log/l10n/app_localizations.dart';
import 'package:url_launcher/url_launcher.dart';

enum LegalDocumentType { termsOfService, privacyPolicy }

class LegalDocumentScreen extends StatelessWidget {
  final LegalDocumentType type;

  const LegalDocumentScreen({super.key, required this.type});

  String _title(AppLocalizations l10n) => switch (type) {
    LegalDocumentType.termsOfService => l10n.aboutTermsNavTitle,
    LegalDocumentType.privacyPolicy => l10n.aboutPrivacyNavTitle,
  };

  List<LegalSection> _sections(AppLocalizations l10n) => switch (type) {
    LegalDocumentType.termsOfService => localizedTermsOfService(l10n),
    LegalDocumentType.privacyPolicy => localizedPrivacyPolicy(l10n),
  };

  String _plainText(AppLocalizations l10n, Locale locale) => [
    _title(l10n),
    l10n.legalLastUpdated(
      DisplayFormat.longDate(LegalCopy.lastUpdatedDate, locale),
    ),
    for (final section in _sections(l10n))
      '${section.heading}\n${section.body}',
  ].join('\n\n');

  Future<void> _copy(BuildContext context) async {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context);
    await Clipboard.setData(ClipboardData(text: _plainText(l10n, locale)));
    if (!context.mounted) return;
    AppSnackBar.success(context, l10n.commonCopiedToClipboard);
  }

  /// Opens the mail app. With no mail app, copies the address instead.
  Future<void> _emailSupport(BuildContext context) async {
    final l10n = context.l10n;
    var launched = false;
    try {
      launched = await launchUrl(
        Uri(
          scheme: 'mailto',
          path: LegalCopy.contactEmail,
          query:
              'subject=${Uri.encodeComponent('${LegalCopy.appName} - ${_title(l10n)}')}',
        ),
      );
    } catch (_) {
      launched = false;
    }
    if (launched || !context.mounted) return;
    await Clipboard.setData(const ClipboardData(text: LegalCopy.contactEmail));
    if (!context.mounted) return;
    AppSnackBar.success(context, l10n.commonEmailCopied);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context);
    final sections = _sections(l10n);
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(_title(l10n)),
        actions: [
          IconButton(
            tooltip: l10n.legalCopyTextTooltip,
            icon: const Icon(Icons.copy_outlined),
            onPressed: () => _copy(context),
          ),
          IconButton(
            tooltip: l10n.legalEmailSupportTooltip,
            icon: const Icon(Icons.mail_outline),
            onPressed: () => _emailSupport(context),
          ),
        ],
      ),
      body: SelectionArea(
        child: ListView.builder(
          padding: EdgeInsetsDirectional.fromSTEB(
            16,
            8,
            16,
            MediaQuery.paddingOf(context).bottom + 32,
          ),
          itemCount: sections.length + 1,
          itemBuilder: (context, index) {
            if (index == 0) {
              return Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(4, 8, 4, 12),
                child: Text(
                  l10n.legalLastUpdated(
                    DisplayFormat.longDate(LegalCopy.lastUpdatedDate, locale),
                  ),
                  style: textTheme.labelMedium?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              );
            }
            final sectionIndex = index - 1;
            final section = sections[sectionIndex];
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (sectionIndex > 0)
                  Divider(
                    height: 32,
                    thickness: 1,
                    color: colorScheme.outlineVariant.withValues(alpha: 0.4),
                  ),
                SemanticHeading(
                  child: Text(
                    section.heading,
                    style: textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  section.body,
                  style: textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                    height: 1.5,
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
