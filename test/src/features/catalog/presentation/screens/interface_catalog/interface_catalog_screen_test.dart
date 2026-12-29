import 'package:app_ui/app_ui.dart';
import 'package:flutter_guide/l10n/app_localizations.dart';
import 'package:flutter_guide/src/core/enums/element_group_enum.dart';
import 'package:flutter_guide/src/core/enums/interface_type_enum.dart';
import 'package:flutter_guide/src/features/catalog/data/samples/sample_components/uis/chat_screen_sample.dart';
import 'package:flutter_guide/src/features/catalog/data/samples/sample_definitions/elements.dart';
import 'package:flutter_guide/src/features/catalog/data/samples/sample_definitions/uis.dart';
import 'package:flutter_guide/src/features/catalog/presentation/screens/component_sample/component_sample_screen.dart';
import 'package:flutter_guide/src/features/catalog/presentation/screens/interface_catalog/interface_catalog_screen.dart';
import 'package:flutter_guide/src/features/catalog/presentation/screens/interface_catalog/widgets/ui_card_widget.dart';
import 'package:flutter_guide/src/shared/widgets/standard_app_bar_widget.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../../../helpers/pump_router_app.dart';

void main() {
  late SharedPreferences prefs;

  setUp(() async {
    prefs = await createMockPrefs();
  });

  /// Pumps the catalog for [type] through the real router.
  ///
  /// Tapping an entry pushes the sample viewer via `ComponentSampleRoute`,
  /// which needs a `GoRouter` above the screen.
  Future<AppLocalizations> pumpCatalog(
    WidgetTester tester,
    InterfaceTypeEnum type,
  ) async {
    await tester.pumpRouterApp(prefs: prefs, location: '/catalog/${type.name}');
    await tester.pump();

    return AppLocalizations.of(
      tester.element(find.byType(InterfaceCatalogScreen)),
    );
  }

  Future<void> search(WidgetTester tester, String text) async {
    await tester.enterText(find.byType(TextField).first, text);
    await tester.pump();
  }

  group('InterfaceCatalogScreen elements', () {
    testWidgets('titles the app bar with the elements label', (tester) async {
      final l10n = await pumpCatalog(tester, InterfaceTypeEnum.element);

      final appBar = tester.widget<StandardAppBarWidget>(
        find.byType(StandardAppBarWidget),
      );

      expect(appBar.titleName, l10n.elements);
    });

    testWidgets('lists the element samples', (tester) async {
      await pumpCatalog(tester, InterfaceTypeEnum.element);

      final element = getElements(
        tester.element(find.byType(InterfaceCatalogScreen)),
      ).firstWhere((element) => element.group == ElementGroup.values.first);

      expect(find.text(element.name), findsOneWidget);
      expect(find.text(element.description), findsOneWidget);
    });

    testWidgets('puts every element under a group', (tester) async {
      await pumpCatalog(tester, InterfaceTypeEnum.element);

      final elements = getElements(
        tester.element(find.byType(InterfaceCatalogScreen)),
      );

      expect(elements.where((element) => element.group == null), isEmpty);
    });

    testWidgets('shows only the groups that a search leaves', (tester) async {
      final l10n = await pumpCatalog(tester, InterfaceTypeEnum.element);

      await search(tester, l10n.passwordField.toUpperCase());

      expect(find.text(l10n.groupInputs), findsOneWidget);
      expect(find.text(l10n.groupLoading), findsNothing);
      expect(find.byType(ListTileItemWidget), findsOneWidget);
    });

    testWidgets('searches the descriptions too', (tester) async {
      final l10n = await pumpCatalog(tester, InterfaceTypeEnum.element);

      await search(tester, l10n.gapsDescription);

      expect(find.text(l10n.gaps), findsOneWidget);
    });

    testWidgets('says when nothing matches, until the search is cleared', (
      tester,
    ) async {
      final l10n = await pumpCatalog(tester, InterfaceTypeEnum.element);

      await search(tester, 'no such element');
      expect(find.text(l10n.noResults), findsOneWidget);

      await tester.tap(find.byTooltip(l10n.clearSearch));
      await tester.pump();
      expect(find.text(l10n.noResults), findsNothing);
      expect(find.byType(ListTileItemWidget), findsWidgets);
    });

    testWidgets('saves an element under its file name', (tester) async {
      final l10n = await pumpCatalog(tester, InterfaceTypeEnum.element);

      await search(tester, l10n.gaps);
      await tester.tap(find.byTooltip(l10n.save));
      await tester.pump();

      expect(prefs.getStringList('saved_elements'), ['gaps']);
      expect(find.text(l10n.savedElement), findsOneWidget);
    });
  });

  group('InterfaceCatalogScreen uis', () {
    testWidgets('titles the app bar with the uis label', (tester) async {
      final l10n = await pumpCatalog(tester, InterfaceTypeEnum.ui);

      final appBar = tester.widget<StandardAppBarWidget>(
        find.byType(StandardAppBarWidget),
      );

      expect(appBar.titleName, l10n.uis);
    });

    testWidgets('lists the ui samples', (tester) async {
      await pumpCatalog(tester, InterfaceTypeEnum.ui);

      final expected = getUis(
        tester.element(find.byType(InterfaceCatalogScreen)),
      );

      expect(expected, isNotEmpty);
      expect(find.text(expected.first.description), findsOneWidget);
    });

    testWidgets('draws a miniature that cannot be reached', (tester) async {
      final l10n = await pumpCatalog(tester, InterfaceTypeEnum.ui);
      await search(tester, l10n.chatScreen);

      expect(find.byType(ChatScreenSample), findsOneWidget);
      expect(find.text('Type a message').hitTestable(), findsNothing);
      expect(find.bySemanticsLabel('Type a message'), findsNothing);
    });

    testWidgets('fits its cards at a large text scale', (tester) async {
      tester.platformDispatcher.textScaleFactorTestValue = 2;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

      await pumpCatalog(tester, InterfaceTypeEnum.ui);

      expect(tester.takeException(), isNull);
    });

    testWidgets('saves a UI', (tester) async {
      final l10n = await pumpCatalog(tester, InterfaceTypeEnum.ui);

      await search(tester, l10n.chatScreen);
      await tester.tap(find.byTooltip(l10n.save));
      await tester.pump();

      expect(prefs.getStringList('saved_uis'), ['chat_screen']);
      expect(find.text(l10n.savedUi), findsOneWidget);
    });

    testWidgets('shows a different list than the elements catalog', (
      tester,
    ) async {
      await pumpCatalog(tester, InterfaceTypeEnum.ui);

      final screenContext = tester.element(
        find.byType(InterfaceCatalogScreen),
      );
      final uiNames = getUis(screenContext).map((item) => item.name).toSet();
      final elementNames = getElements(
        screenContext,
      ).map((item) => item.name).toSet();

      expect(uiNames.intersection(elementNames), isEmpty);
    });
  });

  group('InterfaceCatalogScreen navigation', () {
    testWidgets('opens the sample viewer for a tapped entry', (tester) async {
      await pumpCatalog(tester, InterfaceTypeEnum.ui);

      final items = getUis(tester.element(find.byType(InterfaceCatalogScreen)));
      final first = items.first;

      await tester.tap(
        find.descendant(
          of: find.byType(UiCardWidget),
          matching: find.text(first.description),
        ),
      );
      await tester.pumpAndSettle();

      final screen = tester.widget<ComponentSampleScreen>(
        find.byType(ComponentSampleScreen),
      );

      expect(screen.title, first.name);
      expect(screen.componentName, first.fileName);
      expect(
        screen.filePath,
        'lib/src/features/catalog/data/samples/sample_components/'
        'uis/${first.fileName}_sample.dart',
      );
    });
  });
}
