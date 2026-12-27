import 'package:app_ui/app_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('SectionCardWidget stacks its rows and lets them be tapped', (
    tester,
  ) async {
    var taps = 0;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SectionCardWidget(
            children: <Widget>[
              const ListTileItemWidget(title: 'First'),
              ListTileItemWidget(title: 'Second', onTap: () => taps++),
            ],
          ),
        ),
      ),
    );

    expect(
      tester.getTopLeft(find.text('First')).dy,
      lessThan(tester.getTopLeft(find.text('Second')).dy),
    );

    await tester.tap(find.text('Second'));

    expect(taps, 1);
  });
}
