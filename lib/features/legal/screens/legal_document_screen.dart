import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reintro_log/app/theme/app_theme.dart';
import 'package:reintro_log/core/constants/legal_copy.dart';
import 'package:reintro_log/core/l10n/domain_l10n.dart';
import 'package:reintro_log/core/utils/display_format_utils.dart';
import 'package:reintro_log/core/widgets/app_snack_bar.dart';
import 'package:reintro_log/core/widgets/glass_card.dart';
import 'package:reintro_log/core/widgets/semantic_heading.dart';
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

  List<LegalSection> get _sections => switch (type) {
    LegalDocumentType.termsOfService => LegalCopy.termsOfService,
    LegalDocumentType.privacyPolicy => LegalCopy.privacyPolicy,
  };

  String _plainText(AppLocalizations l10n, Locale locale) => [
    _title(l10n),
    l10n.legalLastUpdated(
      DisplayFormat.longDate(LegalCopy.lastUpdatedDate, locale),
    ),
    for (final section in _sections) '${section.heading}\n${section.body}',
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
        child: ListView(
          padding: EdgeInsetsDirectional.fromSTEB(
            16,
            8,
            16,
            MediaQuery.paddingOf(context).bottom + 32,
          ),
          children: [
            Padding(
              padding: const EdgeInsetsDirectional.symmetric(
                horizontal: 4,
                vertical: 8,
              ),
              child: Text(
                l10n.legalLastUpdated(
                  DisplayFormat.longDate(LegalCopy.lastUpdatedDate, locale),
                ),
                style: textTheme.labelMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            ),
            if (locale.languageCode != 'en')
              Container(
                margin: const EdgeInsetsDirectional.only(top: 4, bottom: 12),
                padding: const EdgeInsetsDirectional.symmetric(
                  horizontal: 14,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: colorScheme.primary.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(AppTheme.radiusControl),
                  border: Border.all(
                    color: colorScheme.primary.withValues(alpha: 0.25),
                  ),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.info_outline,
                      size: 18,
                      color: colorScheme.primary,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        l10n.legalEnglishOnlyNotice,
                        style: textTheme.bodySmall?.copyWith(
                          color: colorScheme.onSurface,
                          height: 1.4,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            GlassCard(
              margin: const EdgeInsetsDirectional.only(top: 4),
              child: Padding(
                padding: const EdgeInsetsDirectional.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (var i = 0; i < _sections.length; i++) ...[
                      if (i > 0) const SizedBox(height: 20),
                      SemanticHeading(
                        child: Text(
                          _sections[i].heading,
                          style: textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        _sections[i].body,
                        style: textTheme.bodyMedium?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                          height: 1.5,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
