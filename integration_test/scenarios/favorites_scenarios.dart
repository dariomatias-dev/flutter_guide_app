import 'package:flutter_guide/src/features/catalog/presentation/screens/saved_components/saved_components_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../support/app_driver.dart';

/// Saving components and finding them again.
void favoritesScenarios() {
  group('favorites', () {
    testWidgets('keeps a saved widget across launches until it is removed', (
      tester,
    ) async {
      const name = 'AbsorbPointer';
      final driver = AppDriver(tester);
      final savedRow = find.descendant(
        of: find.byType(SavedComponentsScreen),
        matching: driver.component(name),
      );

      Future<void> openSavedWidgets() async {
        await driver.tap(find.byTooltip(driver.l10n.favorites));
        await driver.tap(find.byIcon(Icons.widgets_rounded).last);
        await driver.waitFor(find.byType(SavedComponentsScreen));
      }

      await driver.launch();
      await driver.openElementsTab();
      await driver.tap(
        find.descendant(
          of: driver.component(name),
          matching: find.byTooltip(driver.l10n.save),
        ),
      );
      expect(find.text(driver.l10n.savedWidget), findsOneWidget);

      await driver.relaunch();
      await openSavedWidgets();
      expect(savedRow, findsOneWidget);

      await driver.tap(
        find.descendant(
          of: savedRow,
          matching: find.byTooltip(driver.l10n.remove),
        ),
      );

      await driver.relaunch();
      await openSavedWidgets();
      expect(savedRow, findsNothing);
      expect(find.text(driver.l10n.noWidgetSaved), findsOneWidget);
    });
  });
}
