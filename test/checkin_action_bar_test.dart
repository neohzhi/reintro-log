import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reintro_log/core/l10n/locale_engine.dart';
import 'package:reintro_log/features/wellness_checkin/widgets/checkin_action_bar.dart';

import 'l10n/test_l10n_app.dart';

/// `flutter_test` draws every glyph with the Ahem font, which is 1em wide:
/// roughly 1.8x wider than Roboto. CheckInActionBar measures its labels with
/// the real font, so in a test at 1.0x "Save Check-In" would (correctly) not
/// fit side by side and the bar would stack. 0.56 approximates Roboto's
/// average advance so the phone-width case exercises the side-by-side layout.
/// (To test with real metrics instead, load Roboto with a FontLoader.)
const _robotoLike = 0.56;

Widget _host({required double width, double textScale = 1.0}) => MaterialApp(
  localizationsDelegates: kTestLocalizationsDelegates,
  supportedLocales: kSupportedLocales,
  home: MediaQuery(
    data: MediaQueryData(textScaler: TextScaler.linear(textScale)),
    child: Scaffold(
      body: Center(
        child: SizedBox(
          width: width,
          child: CheckInActionBar(
            saving: false,
            onCancel: () {},
            onSave: () {},
          ),
        ),
      ),
    ),
  ),
);

void main() {
  testWidgets('phone width: side by side, equal height, single line', (
    tester,
  ) async {
    await tester.pumpWidget(_host(width: 360, textScale: _robotoLike));
    final cancel = tester.getRect(find.byType(OutlinedButton));
    final save = tester.getRect(find.byType(FilledButton));
    expect(cancel.top, save.top);
    expect(cancel.height, save.height);
    expect(save.width, greaterThan(cancel.width));
    expect(tester.takeException(), isNull);
  });

  testWidgets('labels that do not fit stack instead of wrapping', (
    tester,
  ) async {
    // Ahem metrics at 1.0x: "Save Check-In" needs more than its 3/5 share
    // of 360dp, so the bar must stack with Save on top.
    await tester.pumpWidget(_host(width: 360));
    final cancel = tester.getRect(find.byType(OutlinedButton));
    final save = tester.getRect(find.byType(FilledButton));
    expect(save.bottom, lessThan(cancel.top));
    expect(tester.takeException(), isNull);
  });

  testWidgets('narrow width + 2x text: stacks, Save on top', (tester) async {
    await tester.pumpWidget(_host(width: 280, textScale: 2.0));
    final cancel = tester.getRect(find.byType(OutlinedButton));
    final save = tester.getRect(find.byType(FilledButton));
    expect(save.bottom, lessThan(cancel.top));
    expect(tester.takeException(), isNull);
  });
}
