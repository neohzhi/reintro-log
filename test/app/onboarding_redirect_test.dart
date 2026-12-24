import 'package:flutter_test/flutter_test.dart';
import 'package:reintro_log/app/router.dart';

String? _go(
  String location, {
  required bool onboarded,
  required bool consentCurrent,
}) => resolveOnboardingRedirect(
  hasCompletedOnboarding: onboarded,
  hasAcceptedCurrentLegalTerms: consentCurrent,
  location: location,
);

void main() {
  group('first run (not onboarded, no consent)', () {
    test('every app route is sent to the consent gate', () {
      for (final path in ['/', '/food-vault', '/statistics', '/start-trial']) {
        expect(
          _go(path, onboarded: false, consentCurrent: false),
          '/onboarding',
          reason: path,
        );
      }
    });

    test('only the consent gate and legal pages stay reachable', () {
      for (final path in ['/onboarding', '/legal/terms', '/legal/privacy']) {
        expect(
          _go(path, onboarded: false, consentCurrent: false),
          isNull,
          reason: path,
        );
      }
      for (final path in [
        '/onboarding/tour',
        '/onboarding/starter-kit',
        '/onboarding/first-trial',
      ]) {
        expect(
          _go(path, onboarded: false, consentCurrent: false),
          '/onboarding',
          reason: path,
        );
      }
    });
  });

  group('consent given, onboarding unfinished', () {
    test('resumes at the tour', () {
      expect(
        _go('/', onboarded: false, consentCurrent: true),
        '/onboarding/tour',
      );
    });

    test('onboarding sub-routes stay reachable once consent is current', () {
      for (final path in [
        '/onboarding/tour',
        '/onboarding/starter-kit',
        '/onboarding/first-trial',
      ]) {
        expect(
          _go(path, onboarded: false, consentCurrent: true),
          isNull,
          reason: path,
        );
      }
    });
  });

  group('returning user (onboarded, current consent)', () {
    test('opens the app and can never return to onboarding', () {
      expect(_go('/', onboarded: true, consentCurrent: true), isNull);
      expect(_go('/onboarding', onboarded: true, consentCurrent: true), '/');
      expect(
        _go('/onboarding/tour', onboarded: true, consentCurrent: true),
        '/',
      );
    });

    test('Settings > Replay Intro is allowed', () {
      expect(
        _go(replayIntroPath, onboarded: true, consentCurrent: true),
        isNull,
      );
    });
  });

  group('outdated policy version (onboarded, consent stale)', () {
    test('is sent to the gate from app and onboarding sub-routes', () {
      expect(_go('/', onboarded: true, consentCurrent: false), '/onboarding');
      expect(
        _go('/onboarding/tour', onboarded: true, consentCurrent: false),
        '/onboarding',
      );
    });

    test('can still read the documents from the gate', () {
      expect(
        _go('/legal/privacy', onboarded: true, consentCurrent: false),
        isNull,
      );
    });
  });
}
