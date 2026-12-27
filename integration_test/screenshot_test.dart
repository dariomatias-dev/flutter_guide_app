import 'package:flutter_guide/src/core/constants/languages_app.dart';
import 'package:flutter_guide/src/features/home/widgets/border_list_tile_item_widget.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:material_ui/material_ui.dart';

import 'support/app_driver.dart';

/// Locales captured, in the order the README and Play Store listing use.
const _locales = <String>[
  LanguagesApp.en,
  LanguagesApp.pt,
  LanguagesApp.es,
];

/// Drives the app through its main screens in every supported locale,
/// taking a screenshot of each, so marketing assets (README, Play Store,
/// website) can be generated without manually navigating the app.
///
/// The captures are numbered in the order the README shows them, and each
/// README uses the ones of its own language.
///
/// Run with:
///   flutter drive \
///     --driver=test_driver/integration_test.dart \
///     --target=integration_test/screenshot_test.dart
void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('capture marketing screenshots', (tester) async {
    final driver = AppDriver(tester);

    await binding.convertFlutterSurfaceToImage();

    for (final language in _locales) {
      Future<void> shoot(String name) =>
          binding.takeScreenshot('$language/$name');

      await driver.launch(language: language);
      final l10n = driver.l10n;

      await shoot('01_home');

      await driver.openElementsTab();
      await shoot('02_components');

      await tester.enterText(find.byType(TextField), 'sliver');
      FocusManager.instance.primaryFocus?.unfocus();
      await driver.settle();
      await shoot('03_search');

      await driver.tap(driver.component('SliverAppBar'));
      await driver.tap(find.text(l10n.code));
      await shoot('04_component_code');
      await driver.goBack();

      await driver.openPackagesTab();
      await tester.enterText(find.byType(TextField).last, 'fl_chart');
      await driver.settle();
      await driver.tap(driver.component('fl_chart'));
      await shoot('05_package_preview');
      await driver.goBack();

      await driver.openSettingsTab();
      await driver.tap(find.text(l10n.codeTheme));
      await shoot('06_code_themes');

      await driver.launch(language: language);
      await driver.tap(find.widgetWithText(BorderListTileItemWidget, 'UIs'));
      await driver.tap(find.text(l10n.emailsApp));
      await driver.tap(find.text('Access Screen'));
      await shoot('07_ui_preview');

      await driver.launch(language: language, theme: ThemeMode.dark);
      await shoot('08_dark_theme');
    }
  });
}
