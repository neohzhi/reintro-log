import 'package:cupertino_ui/cupertino_ui.dart'
    show GlobalCupertinoLocalizations;
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reintro_log/app/router.dart';
import 'package:reintro_log/app/theme/app_theme.dart';
import 'package:reintro_log/core/l10n/domain_l10n.dart';
import 'package:reintro_log/core/l10n/locale_controller.dart';
import 'package:reintro_log/core/l10n/locale_engine.dart';
import 'package:reintro_log/core/providers/notification_locale_sync_provider.dart';
import 'package:reintro_log/core/providers/repository_providers.dart';
import 'package:reintro_log/core/providers/service_providers.dart';
import 'package:reintro_log/core/services/export_service.dart';
import 'package:reintro_log/core/services/notification_service.dart';
import 'package:reintro_log/core/services/storage_service.dart';
import 'package:reintro_log/core/utils/error_reporting.dart';
import 'package:reintro_log/data/repositories/food_repository_impl.dart';
import 'package:reintro_log/data/repositories/settings_repository_impl.dart';
import 'package:reintro_log/data/repositories/trial_repository_impl.dart';
import 'package:reintro_log/domain/entities/app_settings.dart';
import 'package:reintro_log/features/settings/application/settings_provider.dart';
import 'package:reintro_log/l10n/app_localizations.dart';

/// Boots the local database and notifications and wires them in as provider
/// overrides. Features depend only on domain interfaces, so this is the single
/// place the concrete storage and notification implementations are chosen.
Future<Widget> buildApp({LocaleController? localeController}) async {
  final effectiveLocaleController = localeController ?? LocaleController();
  if (localeController == null) {
    await effectiveLocaleController.load();
  }

  final storageService = StorageService();
  final notificationService = NotificationService(
    resolveLocale: () => effectiveLocaleController.resolvedLocale,
  );
  Future<void> initNotifications() async {
    try {
      await notificationService.init();
    } catch (error, stack) {
      // Notifications are optional: never stop the journal from opening.
      reportError(error, stack, source: 'notifications.init');
    }
  }

  try {
    // Fatal if storageService.init() fails; notifications are optional and
    // run in parallel to reduce cold-start latency.
    await Future.wait<void>([storageService.init(), initNotifications()]);

    final foodRepository = FoodRepositoryImpl(storageService.foodDao);
    final trialRepository = TrialRepositoryImpl(
      storageService.activeTrialDao,
      storageService.trialHistoryDao,
    );

    return ProviderScope(
      overrides: [
        localeControllerProvider.overrideWithValue(effectiveLocaleController),
        storageServiceProvider.overrideWithValue(storageService),
        transactionRunnerProvider.overrideWithValue(
          storageService.runInTransaction,
        ),
        trialRepositoryProvider.overrideWithValue(trialRepository),
        foodRepositoryProvider.overrideWithValue(foodRepository),
        settingsRepositoryProvider.overrideWithValue(
          SettingsRepositoryImpl(storageService.settingsDao),
        ),
        notificationServiceProvider.overrideWithValue(notificationService),
        exportServiceProvider.overrideWithValue(
          ExportService(
            foodRepository,
            trialRepository,
            runInTransaction: storageService.runInTransaction,
            resolveLocale: () => effectiveLocaleController.resolvedLocale,
          ),
        ),
      ],
      child: ReintroLogApp(router: buildRouter(storageService)),
    );
  } catch (_) {
    // Release the half-opened database so a Retry can open it cleanly.
    await storageService.close();
    rethrow;
  }
}

class ReintroLogApp extends ConsumerWidget {
  final GoRouter router;

  const ReintroLogApp({super.key, required this.router});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final localeController = ref.watch(localeControllerProvider);
    ref.watch(notificationLocaleSyncProvider);
    final (largeText, appThemeMode, settingsHighContrast, reducedMotion) = ref
        .watch(
          settingsProvider.select((asyncSettings) {
            final s = asyncSettings.value;
            return (
              s?.largeText ?? false,
              s?.themeMode ?? AppThemeMode.system,
              s?.highContrast ?? false,
              s?.reducedMotion ?? false,
            );
          }),
        );
    // Combined with the OS contrast setting: either one raises contrast. Read
    // here because it feeds `theme`/`darkTheme`, which MaterialApp needs before
    // `builder` runs.
    final highContrast =
        settingsHighContrast || MediaQuery.highContrastOf(context);

    return ListenableBuilder(
      listenable: localeController,
      builder: (context, _) => MaterialApp.router(
        onGenerateTitle: (context) => context.l10n.appTitle,
        debugShowCheckedModeBanner: false,
        locale: localeController.overrideLocale,
        supportedLocales: kSupportedLocales,
        localeListResolutionCallback: resolveAppLocaleList,
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        theme: AppTheme.light(highContrast: highContrast),
        darkTheme: AppTheme.dark(highContrast: highContrast),
        themeMode: switch (appThemeMode) {
          AppThemeMode.system => ThemeMode.system,
          AppThemeMode.light => ThemeMode.light,
          AppThemeMode.dark => ThemeMode.dark,
        },
        routerConfig: router,
        builder: (context, child) {
          // Pass the native platform TextScaler through unmodified (preserving
          // Android 14+ non-linear scaling and largest iOS Dynamic Type sizes).
          // Only apply the opt-in in-app Large Text boost when enabled.
          final mediaQuery = MediaQuery.of(context);
          final textScaler = largeText
              ? _MultipliedTextScaler(mediaQuery.textScaler, 1.2)
              : mediaQuery.textScaler;
          return MediaQuery(
            data: mediaQuery.copyWith(
              textScaler: textScaler,
              // Propagate the in-app Increase Contrast toggle so widgets calling
              // MediaQuery.highContrastOf(context) stay in sync with AppTheme.
              highContrast: highContrast,
              // Combined with the OS reduced-motion setting: either one disables
              // animations.
              disableAnimations: mediaQuery.disableAnimations || reducedMotion,
            ),
            // Routes paint their own AppBackground so they fully cover whatever
            // they transition over.
            child: child ?? const SizedBox.shrink(),
          );
        },
      ),
    );
  }
}

/// Applies a constant [multiplier] on top of a base [TextScaler] while
/// preserving non-linear platform scaling curves (Android 14+ / iOS Dynamic Type).
class _MultipliedTextScaler extends TextScaler {
  const _MultipliedTextScaler(this.base, this.multiplier);

  final TextScaler base;
  final double multiplier;

  @override
  double scale(double fontSize) => base.scale(fontSize) * multiplier;

  @override
  @Deprecated('Use scale instead.')
  double get textScaleFactor => base.scale(14.0) / 14.0 * multiplier;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is _MultipliedTextScaler &&
        other.base == base &&
        other.multiplier == multiplier;
  }

  @override
  int get hashCode => Object.hash(base, multiplier);
}
