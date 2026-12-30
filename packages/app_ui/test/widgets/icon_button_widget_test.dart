import 'package:app_ui/src/widgets/icon_button_widget.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  Widget wrap(Widget child) => MaterialApp(home: Scaffold(body: child));

  group('IconButtonWidget', () {
    testWidgets('renders the given icon', (tester) async {
      await tester.pumpWidget(
        wrap(
          IconButtonWidget(
            icon: Icons.star,
            onTap: () {},
            tooltip: 'star',
          ),
        ),
      );

      expect(find.byIcon(Icons.star), findsOneWidget);
    });

    testWidgets('is large enough to tap', (tester) async {
      await tester.pumpWidget(
        wrap(
          Center(
            child: IconButtonWidget(
              icon: Icons.star,
              onTap: () {},
              tooltip: 'star',
            ),
          ),
        ),
      );

      expect(
        tester.getSize(find.byType(IconButtonWidget)),
        const Size.square(kMinInteractiveDimension),
      );
    });

    testWidgets('renders a custom child instead of an icon', (tester) async {
      await tester.pumpWidget(
        wrap(
          IconButtonWidget(
            onTap: () {},
            tooltip: 'custom',
            child: const Text('custom'),
          ),
        ),
      );

      expect(find.text('custom'), findsOneWidget);
    });

    testWidgets('invokes onTap when tapped', (tester) async {
      var taps = 0;
      await tester.pumpWidget(
        wrap(
          IconButtonWidget(
            icon: Icons.star,
            onTap: () => taps++,
            tooltip: 'star',
          ),
        ),
      );

      await tester.tap(find.byIcon(Icons.star));

      expect(taps, 1);
    });

    test('asserts when both icon and child are provided', () {
      expect(
        () => IconButtonWidget(
          icon: Icons.star,
          onTap: () {},
          tooltip: 'star',
          child: const Text('x'),
        ),
        throwsAssertionError,
      );
    });
  });
}
