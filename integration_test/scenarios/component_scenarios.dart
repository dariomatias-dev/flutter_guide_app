import 'package:flutter/services.dart';
import 'package:flutter_guide/src/features/catalog/presentation/screens/component_sample/widgets/code_tab/code_tab_widget.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../support/app_driver.dart';

/// Opening a component, using its sample and reading its code.
void componentScenarios() {
  group('component', () {
    testWidgets('runs the sample, shows its source and copies it', (
      tester,
    ) async {
      final driver = AppDriver(tester);
      await driver.launch();
      await driver.openElementsTab();
      await driver.tap(driver.component('AbsorbPointer'));

      await driver.tap(find.byType(Switch));
      await driver.tap(find.text('Tap me'));
      expect(find.text('Taps: 1'), findsOneWidget);

      await driver.tap(find.text(driver.l10n.code));
      expect(find.byType(CodeTabWidget), findsOneWidget);
      expect(
        find.textContaining(
          'class AbsorbPointerSample',
          findRichText: true,
        ),
        findsWidgets,
      );

      await driver.tap(find.byIcon(Icons.more_vert_rounded));
      await driver.tap(find.text(driver.l10n.copy));
      final copied = await Clipboard.getData(Clipboard.kTextPlain);
      expect(copied?.text, contains('class AbsorbPointerSample'));

      await driver.goBack();
      expect(driver.component('AbsorbPointer'), findsOneWidget);
    });

    testWidgets('opens a package from its tab', (tester) async {
      final driver = AppDriver(tester);
      await driver.launch();
      await driver.openPackagesTab();
      await driver.tap(driver.component('animations'));

      expect(find.text('Tap to expand'), findsOneWidget);
    });
  });
}
