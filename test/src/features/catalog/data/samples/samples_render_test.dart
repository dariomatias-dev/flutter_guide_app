import 'package:flutter_guide/l10n/app_localizations.dart';
import 'package:flutter_guide/src/core/constants/languages_app.dart';
import 'package:flutter_guide/src/core/theme/legacy_material_bridge.dart';
import 'package:flutter_guide/src/features/catalog/data/samples/sample_definitions/elements.dart';
import 'package:flutter_guide/src/features/catalog/data/samples/sample_definitions/functions.dart';
import 'package:flutter_guide/src/features/catalog/data/samples/sample_definitions/packages.dart';
import 'package:flutter_guide/src/features/catalog/data/samples/sample_definitions/uis.dart';
import 'package:flutter_guide/src/features/catalog/data/samples/sample_definitions/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

/// Samples that a host test cannot run, each with the reason.
const _skipped = <String, String>{
  'video_player': 'plays through a native plugin',
};

/// Starts an app like the real one, for samples to be opened on.
///
/// The view is wider than a phone because letters of the test font are as
/// wide as they are tall, and would overflow a real width.
Future<NavigatorState> _pumpHost(WidgetTester tester) async {
  tester.view
    ..physicalSize = const Size(800, 1200)
    ..devicePixelRatio = 1;
  addTearDown(tester.view.reset);

  final navigator = GlobalKey<NavigatorState>();

  await tester.pumpWidget(
    ProviderScope(
      child: MaterialApp(
        navigatorKey: navigator,
        localizationsDelegates: LanguagesApp.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: LegacyMaterialBridge.builder,
        home: const SizedBox.shrink(),
      ),
    ),
  );

  return navigator.currentState!;
}

/// Opens [sample] and closes it again, expecting no error on the way.
///
/// It is pushed, as in the app: some samples only work on a route that can be
/// popped.
Future<void> _expectOpens(
  WidgetTester tester,
  NavigatorState navigator,
  String name,
  Widget sample,
) async {
  navigator.push(MaterialPageRoute<void>(builder: (_) => sample));
  await tester.pump();
  await tester.pump(const Duration(seconds: 1));

  expect(tester.takeException(), isNull, reason: name);
  expect(find.byWidget(sample), findsOneWidget, reason: name);

  navigator.popUntil((route) => route.isFirst);
  await tester.pump();
  await tester.pump(const Duration(seconds: 10));

  expect(tester.takeException(), isNull, reason: 'closing $name');
}

/// Opens every sample of the catalog.
///
/// The coverage gate leaves the samples out, so nothing else notices one that
/// throws as soon as it is opened.
void main() {
  group('opens without an error:', () {
    for (final (name, sample) in <(String, Widget)>[
      for (final widget in widgets) (widget.name, widget.sample),
      for (final function in functions) (function.name, function.sample),
      for (final package in packages) (package.name, package.sample),
    ]) {
      testWidgets(name, skip: _skipped.containsKey(name), (tester) async {
        final navigator = await _pumpHost(tester);

        await _expectOpens(tester, navigator, name, sample);
      });
    }

    testWidgets('every element', (tester) async {
      final navigator = await _pumpHost(tester);

      for (final element in getElements(navigator.context)) {
        await _expectOpens(tester, navigator, element.name, element.sample);
      }
    });

    testWidgets('every UI', (tester) async {
      final navigator = await _pumpHost(tester);

      for (final ui in getUis(navigator.context)) {
        await _expectOpens(tester, navigator, ui.name, ui.sample);
      }
    });
  });
}
