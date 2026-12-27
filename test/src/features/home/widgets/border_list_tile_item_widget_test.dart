import 'package:flutter_guide/src/features/home/widgets/border_list_tile_item_widget.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../helpers/pump_app.dart';

void main() {
  group('BorderListTileItemWidget', () {
    testWidgets('renders the title, description and icon', (tester) async {
      await tester.pumpApp(
        BorderListTileItemWidget(
          title: 'Elements',
          description: 'Reusable building blocks',
          icon: Icons.list_alt,
          onTap: () {},
        ),
      );

      expect(find.text('Elements'), findsOneWidget);
      expect(find.text('Reusable building blocks'), findsOneWidget);
      expect(find.byIcon(Icons.list_alt), findsOneWidget);
    });

    testWidgets('invokes onTap when tapped', (tester) async {
      var taps = 0;
      await tester.pumpApp(
        BorderListTileItemWidget(
          title: 'Elements',
          description: 'Reusable building blocks',
          icon: Icons.list_alt,
          onTap: () => taps++,
        ),
      );

      await tester.tap(find.text('Elements'));

      expect(taps, 1);
    });

    testWidgets('ellipsizes a long description instead of overflowing', (
      tester,
    ) async {
      await tester.pumpApp(
        SizedBox(
          width: 160,
          child: BorderListTileItemWidget(
            title: 'Elements',
            description:
                'A description long enough to need more than two '
                'lines at this width, so it has to be cut short',
            icon: Icons.list_alt,
            onTap: () {},
          ),
        ),
      );

      expect(tester.takeException(), isNull);
    });

    for (final emphasized in <bool>[true, false]) {
      testWidgets('fills with the ${emphasized ? 'primary' : 'container'} '
          'color when emphasized is $emphasized', (tester) async {
        await tester.pumpApp(
          BorderListTileItemWidget(
            title: 'Elements',
            description: 'Reusable building blocks',
            icon: Icons.list_alt,
            emphasized: emphasized,
            onTap: () {},
          ),
        );

        final context = tester.element(find.byType(BorderListTileItemWidget));
        final colorScheme = Theme.of(context).colorScheme;
        final material = tester.widget<Material>(
          find
              .descendant(
                of: find.byType(BorderListTileItemWidget),
                matching: find.byType(Material),
              )
              .first,
        );

        expect(
          material.color,
          emphasized ? colorScheme.primary : colorScheme.primaryContainer,
        );
      });
    }
  });
}
