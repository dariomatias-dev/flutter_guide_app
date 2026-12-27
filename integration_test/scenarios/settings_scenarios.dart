import 'package:flutter_guide/src/core/shell/root_navigation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../support/app_driver.dart';

/// Preferences that have to survive closing the app.
void settingsScenarios() {
  group('settings', () {
    testWidgets('keeps the chosen language across launches', (tester) async {
      final driver = AppDriver(tester);
      await driver.launch();
      await driver.openSettingsTab();
      await driver.tap(find.text(driver.l10n.language));
      await driver.tap(find.text('Português'));

      expect(driver.l10n.localeName, 'pt');
      expect(find.text(driver.l10n.language), findsOneWidget);

      await driver.relaunch();
      expect(driver.l10n.localeName, 'pt');
    });

    testWidgets('keeps the chosen theme across launches', (tester) async {
      final driver = AppDriver(tester);
      Brightness brightness() =>
          Theme.of(tester.element(find.byType(RootNavigation))).brightness;

      await driver.launch();
      expect(brightness(), Brightness.light);

      await driver.tap(find.byTooltip(driver.l10n.changeTheme));
      expect(brightness(), Brightness.dark);

      await driver.relaunch();
      expect(brightness(), Brightness.dark);
    });
  });
}
