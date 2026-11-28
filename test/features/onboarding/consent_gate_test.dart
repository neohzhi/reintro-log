import 'package:drift/native.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:reintro_log/app/theme/app_theme.dart';
import 'package:reintro_log/core/providers/repository_providers.dart';
import 'package:reintro_log/core/services/storage_service.dart';
import 'package:reintro_log/data/drift/app_database.dart';
import 'package:reintro_log/data/repositories/settings_repository_impl.dart';
import 'package:reintro_log/features/onboarding/screens/onboarding_screen.dart';

void main() {
  late StorageService storage;

  setUp(() async {
    storage = StorageService(
      database: AppDatabase.forTesting(NativeDatabase.memory()),
    );
    await storage.init();
  });

  tearDown(() async => storage.close());

  Future<void> pumpGate(WidgetTester tester, {double textScale = 1}) async {
    tester.view.physicalSize = const Size(360, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          storageServiceProvider.overrideWithValue(storage),
          settingsRepositoryProvider
              .overrideWithValue(SettingsRepositoryImpl(storage.settingsDao)),
        ],
        child: MaterialApp(
          theme: AppTheme.light(),
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(context)
                .copyWith(textScaler: TextScaler.linear(textScale)),
            child: child!,
          ),
          home: const OnboardingScreen(),
        ),
      ),
    );
    await tester.pump(const Duration(seconds: 1));
  }

  VoidCallback? getStartedAction(WidgetTester tester) => tester
      .widget<FilledButton>(find.widgetWithText(FilledButton, 'Get Started'))
      .onPressed;

  testWidgets('Get Started is disabled until consent and the age check pass',
      (tester) async {
    await pumpGate(tester);
    expect(getStartedAction(tester), isNull);

    await tester.tap(find.byType(Checkbox));
    await tester.pump();

    expect(tester.widget<Checkbox>(find.byType(Checkbox)).value, isTrue);
    // Consent alone is not enough: the age check has not been completed.
    expect(getStartedAction(tester), isNull);
  });

  testWidgets('the consent control is at least 48dp and fits at large text',
      (tester) async {
    await pumpGate(tester, textScale: 2);

    final size = tester.getSize(find.byType(Checkbox));
    expect(size.width, greaterThanOrEqualTo(48));
    expect(size.height, greaterThanOrEqualTo(48));
    expect(tester.takeException(), isNull);
  });
}
