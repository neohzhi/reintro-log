import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:reintro_log/features/wellness_checkin/widgets/checkin_action_bar.dart';

Widget _host({required double width, double textScale = 1.0}) => MaterialApp(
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
  testWidgets('phone width: side by side, equal height, single line',
      (tester) async {
    await tester.pumpWidget(_host(width: 360));
    final cancel = tester.getRect(find.byType(OutlinedButton));
    final save = tester.getRect(find.byType(FilledButton));
    expect(cancel.top, save.top);
    expect(cancel.height, save.height);
    expect(save.width, greaterThan(cancel.width));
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
