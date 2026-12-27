import 'package:flutter_guide/l10n/app_localizations.dart';
import 'package:flutter_guide/src/features/catalog/presentation/screens/component_sample/widgets/component_sample_font_size_selector_widget.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../../../../helpers/pump_app.dart';

void main() {
  group('ComponentSampleFontSizeSelectorWidget', () {
    testWidgets('shows the current size', (tester) async {
      await tester.pumpApp(
        const ComponentSampleFontSizeSelectorWidget(
          fontSize: 12,
          onDecrease: null,
          onIncrease: null,
        ),
      );

      expect(find.text('12'), findsOneWidget);
    });

    testWidgets('calls the matching action through its label', (tester) async {
      var decreases = 0;
      var increases = 0;

      await tester.pumpApp(
        ComponentSampleFontSizeSelectorWidget(
          fontSize: 12,
          onDecrease: () => decreases++,
          onIncrease: () => increases++,
        ),
      );

      final l10n = AppLocalizations.of(
        tester.element(find.byType(ComponentSampleFontSizeSelectorWidget)),
      );

      await tester.tap(find.byTooltip(l10n.decreaseFontSize));
      expect((decreases, increases), (1, 0));

      await tester.tap(find.byTooltip(l10n.increaseFontSize));
      expect((decreases, increases), (1, 1));
    });

    testWidgets('disables an action that is null', (tester) async {
      await tester.pumpApp(
        ComponentSampleFontSizeSelectorWidget(
          fontSize: 16,
          onDecrease: () {},
          onIncrease: null,
        ),
      );

      IconButton button(IconData icon) =>
          tester.widget(find.widgetWithIcon(IconButton, icon));

      expect(button(Icons.text_decrease_rounded).onPressed, isNotNull);
      expect(button(Icons.text_increase_rounded).onPressed, isNull);
    });
  });
}
