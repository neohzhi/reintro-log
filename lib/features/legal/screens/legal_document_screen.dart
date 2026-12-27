import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:reintro_log/core/constants/legal_copy.dart';
import 'package:reintro_log/core/widgets/app_snack_bar.dart';
import 'package:reintro_log/core/widgets/glass_card.dart';
import 'package:reintro_log/core/widgets/semantic_heading.dart';

enum LegalDocumentType { termsOfService, privacyPolicy }

class LegalDocumentScreen extends StatelessWidget {
  final LegalDocumentType type;

  const LegalDocumentScreen({super.key, required this.type});

  String get _title => switch (type) {
    LegalDocumentType.termsOfService => LegalCopy.termsOfServiceTitle,
    LegalDocumentType.privacyPolicy => LegalCopy.privacyPolicyTitle,
  };

  List<LegalSection> get _sections => switch (type) {
    LegalDocumentType.termsOfService => LegalCopy.termsOfService,
    LegalDocumentType.privacyPolicy => LegalCopy.privacyPolicy,
  };

  String get _plainText => [
    _title,
    'Last updated: ${LegalCopy.lastUpdated}',
    for (final section in _sections) '${section.heading}\n${section.body}',
  ].join('\n\n');

  Future<void> _copy(BuildContext context) async {
    await Clipboard.setData(ClipboardData(text: _plainText));
    if (!context.mounted) return;
    AppSnackBar.success(context, 'Copied to clipboard.');
  }

  /// Opens the mail app. With no mail app, copies the address instead.
  Future<void> _emailSupport(BuildContext context) async {
    var launched = false;
    try {
      launched = await launchUrl(
        // Built by hand: `queryParameters` would encode spaces as '+', which
        // mail apps show literally in the subject.
        Uri(
          scheme: 'mailto',
          path: LegalCopy.contactEmail,
          query:
              'subject=${Uri.encodeComponent('${LegalCopy.appName} - $_title')}',
        ),
      );
    } catch (_) {
      launched = false;
    }
    if (launched || !context.mounted) return;
    await Clipboard.setData(const ClipboardData(text: LegalCopy.contactEmail));
    if (!context.mounted) return;
    AppSnackBar.success(context, 'Email address copied.');
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(_title),
        actions: [
          IconButton(
            tooltip: 'Copy text',
            icon: const Icon(Icons.copy_outlined),
            onPressed: () => _copy(context),
          ),
          IconButton(
            tooltip: 'Email support',
            icon: const Icon(Icons.mail_outline),
            onPressed: () => _emailSupport(context),
          ),
        ],
      ),
      body: SelectionArea(
        child: ListView(
          padding: EdgeInsets.fromLTRB(
            16,
            8,
            16,
            MediaQuery.paddingOf(context).bottom + 32,
          ),
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
              child: Text(
                'Last updated: ${LegalCopy.lastUpdated}',
                style: textTheme.labelMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            ),
            GlassCard(
              margin: const EdgeInsets.only(top: 4),
              child: Padding(
                padding: const EdgeInsets.all(20),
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
