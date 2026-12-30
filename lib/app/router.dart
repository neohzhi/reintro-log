import 'package:cupertino_ui/cupertino_ui.dart' show CupertinoPage;
import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import 'package:reintro_log/core/animation/motion.dart';
import 'package:reintro_log/core/services/storage_service.dart';
import 'package:reintro_log/core/widgets/app_background.dart';
import 'package:reintro_log/features/food_vault/screens/food_detail_screen.dart';
import 'package:reintro_log/features/food_vault/screens/food_vault_screen.dart';
import 'package:reintro_log/features/food_vault/screens/manage_categories_screen.dart';
import 'package:reintro_log/features/history/screens/history_screen.dart';
import 'package:reintro_log/features/home/screens/home_screen.dart';
import 'package:reintro_log/features/legal/licenses_screen.dart';
import 'package:reintro_log/features/legal/screens/legal_document_screen.dart';
import 'package:reintro_log/features/onboarding/screens/onboarding_first_trial_screen.dart';
import 'package:reintro_log/features/onboarding/screens/onboarding_screen.dart';
import 'package:reintro_log/features/onboarding/screens/onboarding_starter_kit_screen.dart';
import 'package:reintro_log/features/onboarding/screens/onboarding_tour_screen.dart';
import 'package:reintro_log/features/settings/screens/about_screen.dart';
import 'package:reintro_log/features/settings/screens/settings_screen.dart';
import 'package:reintro_log/features/statistics/screens/statistics_screen.dart';
import 'package:reintro_log/features/trial_workflow/screens/start_trial_screen.dart';
import 'package:reintro_log/features/wellness_checkin/screens/checkin_sheet.dart';
import 'package:reintro_log/app/main_shell.dart';

const legalTermsRouteName = 'legal-terms';
const legalPrivacyRouteName = 'legal-privacy';
const legalLicensesRouteName = 'legal-licenses';

/// Intro replay from Settings. Deliberately outside `/onboarding`, which the
/// redirect closes once onboarding is done.
const replayIntroPath = '/replay-intro';

/// Standard push transition: a soft fade with a short upward drift. Collapses
/// to an instant cut under Reduced Motion.
///
/// On iOS it is a [CupertinoPage] instead, because a custom transition has no
/// edge-swipe back gesture. Reduced Motion keeps the instant cut there too
/// (Cupertino's slide ignores it); the app bar's back button still works.
Page<T> _fadeThroughPage<T>({
  required BuildContext context,
  required GoRouterState state,
  required Widget child,
}) {
  if (Theme.of(context).platform == TargetPlatform.iOS &&
      !MediaQuery.disableAnimationsOf(context)) {
    return CupertinoPage<T>(key: state.pageKey, child: child);
  }
  return CustomTransitionPage<T>(
    key: state.pageKey,
    child: child,
    transitionDuration: AppMotion.normal,
    reverseTransitionDuration: AppMotion.normal,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      if (MediaQuery.disableAnimationsOf(context)) return child;

      final curved = CurvedAnimation(
        parent: animation,
        curve: AppMotion.entranceCurve,
        reverseCurve: AppMotion.exitCurve,
      );
      // The outgoing page fades back slightly so the incoming one reads as
      // arriving in front of it.
      final outgoingFade = CurvedAnimation(
        parent: secondaryAnimation,
        curve: AppMotion.entranceCurve,
      );
      return FadeTransition(
        opacity: outgoingFade.drive(Tween(begin: 1.0, end: 0.94)),
        child: FadeTransition(
          opacity: curved,
          child: SlideTransition(
            position: curved.drive(
              Tween<Offset>(begin: const Offset(0, 0.035), end: Offset.zero),
            ),
            child: child,
          ),
        ),
      );
    },
  );
}

/// Transition for modal-style screens (the check-in flow): slides up from the
/// bottom with a fade.
CustomTransitionPage<T> _modalPage<T>({
  required BuildContext context,
  required GoRouterState state,
  required Widget child,
}) {
  return CustomTransitionPage<T>(
    key: state.pageKey,
    child: child,
    transitionDuration: AppMotion.normal,
    reverseTransitionDuration: AppMotion.fast,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      if (MediaQuery.disableAnimationsOf(context)) return child;
      final curved = CurvedAnimation(
        parent: animation,
        curve: AppMotion.entranceCurve,
        reverseCurve: AppMotion.exitCurve,
      );
      return FadeTransition(
        opacity: curved,
        child: SlideTransition(
          position: curved.drive(
            Tween<Offset>(begin: const Offset(0, 0.08), end: Offset.zero),
          ),
          child: child,
        ),
      );
    },
  );
}

/// Decides where launch and navigation go, from persisted state only.
///
/// [hasCompletedOnboarding] and [hasAcceptedCurrentLegalTerms] come from
/// [StorageService]'s in-memory mirror, loaded before the first frame, so the
/// first screen is never the wrong one. Returns null to stay on [location].
@visibleForTesting
String? resolveOnboardingRedirect({
  required bool hasCompletedOnboarding,
  required bool hasAcceptedCurrentLegalTerms,
  required String location,
}) {
  // True when `LegalCopy.legalVersion` moved past the accepted version, even
  // if onboarding is complete.
  final needsLegalReconsent = !hasAcceptedCurrentLegalTerms;

  // True during first-launch onboarding or when consent is stale. Both go
  // through the same gate; OnboardingScreen tells them apart.
  final stillOnboarding = !hasCompletedOnboarding || needsLegalReconsent;

  final goingToOnboarding = location.startsWith('/onboarding');
  final goingToLegalDocument = location.startsWith('/legal/');

  if (needsLegalReconsent) {
    // Only the consent gate and legal documents are reachable before current
    // legal/age consent is recorded; block direct navigation to /onboarding/*
    // sub-routes.
    if (location == '/onboarding' || goingToLegalDocument) return null;
    return '/onboarding';
  }
  if (stillOnboarding && !goingToOnboarding && !goingToLegalDocument) {
    // Consent is current, so resume at the tour.
    return '/onboarding/tour';
  }
  if (!stillOnboarding && goingToOnboarding) return '/';
  return null;
}

GoRouter buildRouter(StorageService storageService) {
  return GoRouter(
    initialLocation: '/',
    redirect: (context, state) => resolveOnboardingRedirect(
      hasCompletedOnboarding: storageService.hasCompletedOnboarding,
      hasAcceptedCurrentLegalTerms: storageService.hasAcceptedCurrentLegalTerms,
      location: state.matchedLocation,
    ),
    routes: [
      GoRoute(
        path: '/onboarding',
        name: 'onboarding',
        pageBuilder: (context, state) => _fadeThroughPage(
          context: context,
          state: state,
          child: const AppBackground(child: OnboardingScreen()),
        ),
      ),
      GoRoute(
        path: '/onboarding/tour',
        name: 'onboarding-tour',
        pageBuilder: (context, state) => _fadeThroughPage(
          context: context,
          state: state,
          child: const AppBackground(child: OnboardingTourScreen()),
        ),
      ),
      GoRoute(
        path: '/onboarding/starter-kit',
        name: 'onboarding-starter-kit',
        pageBuilder: (context, state) => _fadeThroughPage(
          context: context,
          state: state,
          child: const AppBackground(child: OnboardingStarterKitScreen()),
        ),
      ),
      GoRoute(
        path: '/onboarding/first-trial',
        name: 'onboarding-first-trial',
        pageBuilder: (context, state) => _fadeThroughPage(
          context: context,
          state: state,
          child: const AppBackground(child: OnboardingFirstTrialScreen()),
        ),
      ),
      GoRoute(
        path: replayIntroPath,
        name: 'replay-intro',
        pageBuilder: (context, state) => _fadeThroughPage(
          context: context,
          state: state,
          child: const AppBackground(child: OnboardingTourScreen(replay: true)),
        ),
      ),
      GoRoute(
        path: '/start-trial',
        name: 'start-trial',
        pageBuilder: (context, state) => _fadeThroughPage(
          context: context,
          state: state,
          child: const AppBackground(child: StartTrialScreen()),
        ),
      ),
      GoRoute(
        path: '/checkin',
        name: 'checkin',
        pageBuilder: (context, state) => _modalPage(
          context: context,
          state: state,
          child: const AppBackground(child: CheckInSheet()),
        ),
      ),
      GoRoute(
        path: '/legal/terms',
        name: legalTermsRouteName,
        pageBuilder: (context, state) => _fadeThroughPage(
          context: context,
          state: state,
          child: const AppBackground(
            child: LegalDocumentScreen(type: LegalDocumentType.termsOfService),
          ),
        ),
      ),
      GoRoute(
        path: '/legal/privacy',
        name: legalPrivacyRouteName,
        pageBuilder: (context, state) => _fadeThroughPage(
          context: context,
          state: state,
          child: const AppBackground(
            child: LegalDocumentScreen(type: LegalDocumentType.privacyPolicy),
          ),
        ),
      ),
      GoRoute(
        path: '/legal/licenses',
        name: legalLicensesRouteName,
        pageBuilder: (context, state) => _fadeThroughPage(
          context: context,
          state: state,
          child: const AppBackground(child: LicensesScreen()),
        ),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            AppBackground(child: MainShell(navigationShell: navigationShell)),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/',
                name: 'home',
                builder: (context, state) => const HomeScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/food-vault',
                name: 'food-vault',
                builder: (context, state) => const FoodVaultScreen(),
                routes: [
                  GoRoute(
                    path: 'manage-categories',
                    name: 'manage-categories',
                    pageBuilder: (context, state) => _fadeThroughPage(
                      context: context,
                      state: state,
                      child: const AppBackground(
                        child: ManageCategoriesScreen(),
                      ),
                    ),
                  ),
                  GoRoute(
                    path: ':foodId',
                    name: 'food-detail',
                    pageBuilder: (context, state) => _fadeThroughPage(
                      context: context,
                      state: state,
                      child: AppBackground(
                        child: FoodDetailScreen(
                          foodId: state.pathParameters['foodId']!,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/statistics',
                name: 'statistics',
                builder: (context, state) => const StatisticsScreen(),
                routes: [
                  GoRoute(
                    path: 'history',
                    name: 'history',
                    pageBuilder: (context, state) => _fadeThroughPage(
                      context: context,
                      state: state,
                      child: const AppBackground(child: HistoryScreen()),
                    ),
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/settings',
                name: 'settings',
                builder: (context, state) => const SettingsScreen(),
                routes: [
                  GoRoute(
                    path: 'about',
                    name: 'about',
                    pageBuilder: (context, state) => _fadeThroughPage(
                      context: context,
                      state: state,
                      child: const AppBackground(child: AboutScreen()),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    ],
  );
}
