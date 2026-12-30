import 'package:reintro_log/core/constants/legal_copy.dart';
import 'package:reintro_log/l10n/app_localizations.dart';

/// Builds the localized Terms of Service shown inside the app.
///
/// The canonical English source in `legal_copy.dart` remains untouched so
/// `tool/generate_legal_docs.py` stays synchronized with the hosted legal
/// documents in `docs/legal/`.
List<LegalSection> localizedTermsOfService(AppLocalizations l10n) => [
  LegalSection(
    l10n.termsS1Heading,
    l10n.termsS1Body(LegalCopy.appName, LegalCopy.publisher),
  ),
  LegalSection(l10n.termsS2Heading, l10n.termsS2Body(LegalCopy.appName)),
  LegalSection(l10n.termsS3Heading, l10n.termsS3Body),
  LegalSection(l10n.termsS4Heading, l10n.termsS4Body),
  LegalSection(l10n.termsS5Heading, l10n.termsS5Body),
  LegalSection(l10n.termsS6Heading, l10n.termsS6Body),
  LegalSection(l10n.termsS7Heading, l10n.termsS7Body),
  LegalSection(l10n.termsS8Heading, l10n.termsS8Body),
  LegalSection(l10n.termsS9Heading, l10n.termsS9Body),
  LegalSection(l10n.termsS10Heading, l10n.termsS10Body),
  LegalSection(l10n.termsS11Heading, l10n.termsS11Body(LegalCopy.contactEmail)),
];

/// Builds the localized Privacy Policy shown inside the app.
List<LegalSection> localizedPrivacyPolicy(AppLocalizations l10n) => [
  LegalSection(
    l10n.privacyS1Heading,
    l10n.privacyS1Body(
      LegalCopy.appName,
      LegalCopy.contactEmail,
      LegalCopy.publisher,
    ),
  ),
  LegalSection(l10n.privacyS2Heading, l10n.privacyS2Body),
  LegalSection(l10n.privacyS3Heading, l10n.privacyS3Body),
  LegalSection(l10n.privacyS4Heading, l10n.privacyS4Body),
  LegalSection(
    l10n.privacyS5Heading,
    l10n.privacyS5Body(LegalCopy.contactEmail),
  ),
  LegalSection(l10n.privacyS6Heading, l10n.privacyS6Body),
  LegalSection(
    l10n.privacyS7Heading,
    l10n.privacyS7Body(LegalCopy.contactEmail),
  ),
  LegalSection(l10n.privacyS8Heading, l10n.privacyS8Body),
  LegalSection(
    l10n.privacyS9Heading,
    l10n.privacyS9Body(LegalCopy.contactEmail),
  ),
  LegalSection(l10n.privacyS10Heading, l10n.privacyS10Body),
  LegalSection(
    l10n.privacyS11Heading,
    l10n.privacyS11Body(LegalCopy.contactEmail),
  ),
];
