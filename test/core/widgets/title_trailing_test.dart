import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:reintro_log/core/widgets/title_trailing.dart';

const _label = Key('label');
const _trailing = Key('trailing');

Future<void> _pump(
  WidgetTester tester, {
  required double width,
  TextDirection direction = TextDirection.ltr,
}) => tester.pumpWidget(
  Directionality(
    textDirection: direction,
    child: Align(
      alignment: Alignment.topLeft,
      child: SizedBox(
        width: width,
        child: TitleTrailing(
          label: const SizedBox(key: _label, width: 100, height: 20),
          trailing: const SizedBox(key: _trailing, width: 50, height: 30),
        ),
      ),
    ),
  ),
);

void main() {
  testWidgets('pins trailing to the top end beside the label', (tester) async {
    await _pump(tester, width: 300);

    expect(tester.getTopLeft(find.byKey(_trailing)), const Offset(250, 0));
    expect(tester.getTopLeft(find.byKey(_label)), Offset.zero);
    expect(tester.getSize(find.byType(TitleTrailing)), const Size(300, 30));
  });

  testWidgets('keeps the corner and drops the label when too narrow', (
    tester,
  ) async {
    await _pump(tester, width: 120);

    expect(tester.getTopLeft(find.byKey(_trailing)), const Offset(70, 0));
    expect(tester.getTopLeft(find.byKey(_label)), const Offset(0, 34));
    expect(tester.getSize(find.byType(TitleTrailing)), const Size(120, 54));
  });

  testWidgets('mirrors in right-to-left layouts', (tester) async {
    await _pump(tester, width: 300, direction: TextDirection.rtl);

    expect(tester.getTopLeft(find.byKey(_trailing)), Offset.zero);
    expect(tester.getTopLeft(find.byKey(_label)), const Offset(200, 0));
  });
}
