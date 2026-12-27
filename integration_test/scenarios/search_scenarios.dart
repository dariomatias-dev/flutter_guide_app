import 'package:flutter_guide/src/shared/widgets/card_widget/card_widget.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../support/app_driver.dart';

/// Filtering the catalog by name.
void searchScenarios() {
  group('search', () {
    testWidgets('filters the catalog and clears the filter', (tester) async {
      final driver = AppDriver(tester);
      await driver.launch();
      await driver.openElementsTab();
      final field = find.byType(TextField);

      await tester.enterText(field, 'sliverg');
      await driver.settle();
      expect(find.byType(CardWidget), findsOneWidget);
      expect(driver.component('SliverGrid'), findsOneWidget);

      await tester.enterText(field, 'no such widget');
      await driver.settle();
      expect(find.byType(CardWidget), findsNothing);

      await driver.tap(find.byTooltip(driver.l10n.clearSearch));
      expect(driver.component('AbsorbPointer'), findsOneWidget);
    });
  });
}
