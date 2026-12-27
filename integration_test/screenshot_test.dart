import 'package:flutter_guide/src/core/constants/languages_app.dart';
import 'package:flutter_guide/src/features/home/widgets/border_list_tile_item_widget.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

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

      await driver.tap(
        find.widgetWithText(BorderListTileItemWidget, l10n.elements),
      );
      await shoot('02_catalog_elements');
      await driver.goBack();

      await driver.tap(find.widgetWithText(BorderListTileItemWidget, 'UIs'));
      await shoot('03_catalog_uis');
      await driver.goBack();

      await driver.openElementsTab();
      await shoot('04_elements_tab');

      await driver.tap(driver.component('ActionChip'));
      await shoot('05_component_detail');

      await driver.tap(find.text(l10n.code));
      await shoot('06_component_code');
      await driver.goBack();

      await driver.openPackagesTab();
      await shoot('07_packages_tab');

      await driver.openSettingsTab();
      await shoot('08_settings');

      await driver.tap(find.text(l10n.codeTheme));
      await shoot('09_code_theme_selector');
    }
  });
}
