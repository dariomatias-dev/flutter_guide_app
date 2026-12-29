import 'package:flutter_guide/src/features/catalog/data/samples/sample_components/uis/cart_screen_sample.dart';
import 'package:flutter_guide/src/features/catalog/presentation/screens/component_sample/component_sample_screen.dart';
import 'package:flutter_guide/src/features/catalog/presentation/screens/saved_components/saved_components_screen.dart';
import 'package:flutter_guide/src/features/home/widgets/border_list_tile_item_widget.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../support/app_driver.dart';

/// Browsing the elements and the UIs from the home screen.
void interfaceScenarios() {
  testWidgets('opens a UI from its miniature, ready to use', (tester) async {
    final driver = AppDriver(tester);
    await driver.launch();

    await driver.tap(
      find.widgetWithText(BorderListTileItemWidget, driver.l10n.uis),
    );
    await driver.tap(find.text(driver.l10n.cartScreen));
    await driver.waitFor(find.byType(ComponentSampleScreen));
    await driver.tap(find.text('Check out'));

    expect(
      find.descendant(
        of: find.byType(CartScreenSample),
        matching: find.text('Your cart is empty'),
      ),
      findsOneWidget,
    );
  });

  testWidgets('keeps a saved element after a restart', (tester) async {
    final driver = AppDriver(tester);
    await driver.launch();

    await driver.tap(
      find.widgetWithText(BorderListTileItemWidget, driver.l10n.elements),
    );
    await tester.enterText(find.byType(TextField), driver.l10n.starRating);
    await driver.settle();
    await driver.tap(find.byTooltip(driver.l10n.save));

    await driver.relaunch();
    await driver.tap(find.byTooltip(driver.l10n.favorites));
    await driver.tap(find.byIcon(Icons.extension_rounded).last);
    await driver.waitFor(find.byType(SavedComponentsScreen));

    expect(find.text(driver.l10n.starRating), findsOneWidget);
  });
}
