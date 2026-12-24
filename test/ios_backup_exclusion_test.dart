import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Privacy Policy section 6 says the App opts out of device backup on both
/// platforms. These guards fail if either opt-out is removed without updating
/// the policy (and `LegalCopy.legalVersion`).
void main() {
  test('Android backup stays disabled', () {
    expect(
      File('android/app/src/main/AndroidManifest.xml').readAsStringSync(),
      contains('android:allowBackup="false"'),
    );
  });

  test('iOS excludes the journal from backup after creating directories', () {
    final source = File('ios/Runner/AppDelegate.swift').readAsStringSync();
    expect(source, contains('createDirectory('));
    expect(source, contains('isExcludedFromBackup = true'));
    expect(
      source.indexOf('createDirectory('),
      lessThan(source.indexOf('setResourceValues(values)')),
    );
  });
}
