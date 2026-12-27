import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:reintro_log/core/constants/legal_copy.dart';

/// Guards the promises in the Privacy Policy ("no analytics, no tracking, no
/// internet use, no location"). If one of these fails, either undo the change
/// or update LegalCopy (and bump LegalCopy.legalVersion) *and* the Play Data
/// safety / App Store privacy answers before shipping.
void main() {
  // Packages that would make the policy's "no network, no analytics, no
  // accounts, no ads" claims untrue. Adding one is a deliberate legal change.
  const forbiddenPackages = <String>[
    'firebase_core',
    'firebase_analytics',
    'firebase_crashlytics',
    'firebase_auth',
    'cloud_firestore',
    'firebase_messaging',
    'sentry_flutter',
    'amplitude_flutter',
    'mixpanel_flutter',
    'appsflyer_sdk',
    'adjust_sdk',
    'google_mobile_ads',
    'purchases_flutter',
    'onesignal_flutter',
    'facebook_app_events',
    'http',
    'dio',
    'web_socket_channel',
    'geolocator',
    'location',
    'google_sign_in',
    'sign_in_with_apple',
    'in_app_purchase',
  ];

  test('pubspec has no network, analytics, ads, auth or location packages', () {
    final pubspec = File('pubspec.yaml').readAsStringSync();
    final dependencyLines = pubspec
        .split('\n')
        .where((l) => RegExp(r'^\s{2}[a-z0-9_]+:').hasMatch(l))
        .map((l) => l.trim().split(':').first)
        .toSet();
    for (final name in forbiddenPackages) {
      expect(
        dependencyLines.contains(name),
        isFalse,
        reason: '"$name" contradicts the Privacy Policy; see LegalCopy.',
      );
    }
  });

  test('release manifest strips INTERNET and exact-alarm permissions', () {
    final releaseManifest = File('android/app/src/release/AndroidManifest.xml')
        .readAsStringSync();
    final manifest = File('android/app/src/main/AndroidManifest.xml')
        .readAsStringSync();
    expect(
      RegExp(r'android\.permission\.INTERNET"\s+tools:node="remove"')
          .hasMatch(releaseManifest),
      isTrue,
      reason: 'INTERNET must be removed in the release manifest.',
    );
    expect(
      manifest.contains('android.permission.INTERNET'),
      isFalse,
      reason: 'Main manifest must not declare INTERNET.',
    );
    for (final alarm in const ['SCHEDULE_EXACT_ALARM', 'USE_EXACT_ALARM']) {
      expect(
        RegExp('android\\.permission\\.$alarm"\\s+tools:node="remove"')
            .hasMatch(manifest),
        isTrue,
        reason: '$alarm must stay removed (Play restricts it).',
      );
    }
    for (final sensitive in const [
      'ACCESS_FINE_LOCATION',
      'ACCESS_COARSE_LOCATION',
      'ACCESS_BACKGROUND_LOCATION',
      'CAMERA',
      'RECORD_AUDIO',
      'READ_CONTACTS',
      'READ_EXTERNAL_STORAGE',
      'WRITE_EXTERNAL_STORAGE',
      'READ_MEDIA_IMAGES',
      'AD_ID',
    ]) {
      expect(
        manifest.contains(sensitive),
        isFalse,
        reason: '$sensitive is not covered by the Privacy Policy.',
      );
    }
  });

  test('Android backup stays disabled and rule files set path="."', () {
    final manifest = File('android/app/src/main/AndroidManifest.xml')
        .readAsStringSync();
    expect(manifest.contains('android:allowBackup="false"'), isTrue);
    for (final f in const ['data_extraction_rules.xml', 'backup_rules.xml']) {
      final file = File('android/app/src/main/res/xml/$f');
      expect(file.existsSync(), isTrue);
      final excludes = RegExp(r'<exclude\b[^>]*>')
          .allMatches(file.readAsStringSync())
          .map((m) => m.group(0)!)
          .toList();
      expect(excludes, isNotEmpty, reason: '$f must declare <exclude> rules.');
      for (final tag in excludes) {
        expect(
          tag.contains('path="."'),
          isTrue,
          reason: '$f tag missing path=".": $tag',
        );
      }
    }
  });

  test(
    'Android manifest declares mailto queries without forbidden permissions',
    () {
      final manifest = File('android/app/src/main/AndroidManifest.xml')
          .readAsStringSync();
      expect(manifest, contains('<queries>'));
      expect(manifest, contains('android.intent.action.VIEW'));
      expect(manifest, contains('android.intent.action.SENDTO'));
      expect(manifest, contains('android:scheme="mailto"'));
    },
  );

  test('legal text is versioned and names a contact', () {
    expect(LegalCopy.legalVersion, greaterThanOrEqualTo(1));
    expect(LegalCopy.contactEmail, contains('@'));
    expect(LegalCopy.privacyPolicy, isNotEmpty);
    expect(LegalCopy.termsOfService, isNotEmpty);
  });
}
