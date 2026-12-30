import 'dart:io';

import 'package:flutter/semantics.dart';
import 'package:flutter/services.dart';
import 'package:flutter_guide/src/core/constants/shared_preferences_keys.dart';
import 'package:flutter_guide/src/core/di/ads_enabled_provider.dart';
import 'package:flutter_guide/src/core/di/deep_link_source_provider.dart';
import 'package:flutter_guide/src/core/di/shared_preferences_provider.dart';
import 'package:flutter_guide/src/core/router/app_router.dart';
import 'package:flutter_guide/src/features/settings/data/providers/app_version_repository_provider.dart';
import 'package:flutter_guide/src/flutter_guide_app.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers/fake_deep_link_source.dart';
import '../helpers/pump_router_app.dart';

/// Every screen of the app: its location, and what to tap once there.
final _screens = <String, (String, Finder?)>{
  'home': ('/', null),
  'components': ('/', find.byIcon(Icons.widgets_outlined)),
  'packages': ('/', find.byIcon(Icons.archive_outlined)),
  'settings': ('/', find.byIcon(Icons.settings_outlined)),
  'elements': ('/catalog/element', null),
  'UIs': ('/catalog/ui', null),
  'saved components': ('/saved/widget', null),
  'saved UIs': ('/saved/uis', null),
  'component preview': ('/component/widget/Container', null),
  'component code': (
    '/component/widget/Container',
    find.widgetWithText(Tab, 'Code'),
  ),
  'code themes': ('/code-theme', null),
};

/// The 48 px guideline, without the halves of a tab bar: they are 36 px high
/// by design, and half a screen wide.
class _TapTargets extends MinimumTapTargetGuideline {
  const _TapTargets()
    : super(
        size: const Size.square(kMinInteractiveDimension),
        link: 'https://support.google.com/accessibility/android/answer/7101858',
      );

  @override
  bool shouldSkipNode(SemanticsNode node) =>
      RegExp(r'\nTab \d of \d$').hasMatch(node.label) ||
      super.shouldSkipNode(node);
}

/// The 4.5:1 guideline, without the destinations of the bottom bar.
///
/// It samples the whole destination, and takes the pill behind the selected
/// icon for the color of the text.
class _Contrast extends MinimumTextContrastGuideline {
  const _Contrast();

  @override
  bool shouldSkipNode(SemanticsData data) =>
      RegExp(r'^(Home|Elements|Packages|Settings)$').hasMatch(data.label) ||
      super.shouldSkipNode(data);
}

/// Loads the font of the app, since the letters of the test one are as wide as
/// they are tall and would overflow a real width.
Future<void> _loadRoboto() async {
  final fonts =
      '${Platform.environment['FLUTTER_ROOT']}'
      '/bin/cache/artifacts/material_fonts';
  final loader = FontLoader('Roboto');

  for (final weight in <String>['Regular', 'Medium', 'Bold']) {
    final bytes = File('$fonts/Roboto-$weight.ttf').readAsBytesSync();
    loader.addFont(Future.value(ByteData.sublistView(bytes)));
  }

  await loader.load();
}

/// Pumps fixed frames: some of the UI miniatures never settle.
Future<void> _frames(WidgetTester tester) async {
  for (var frame = 0; frame < 15; frame++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

/// Opens the whole app, with its real theme, on [screen].
Future<void> _open(
  WidgetTester tester,
  (String, Finder?) screen, {
  Size size = const Size(400, 800),
  ThemeMode themeMode = ThemeMode.light,
}) async {
  tester.view
    ..physicalSize = size
    ..devicePixelRatio = 1;
  addTearDown(tester.view.reset);

  final prefs = await createMockPrefs(<String, Object>{
    SharedPreferencesKeys.themeKey: themeMode.name,
    'saved_widgets': <String>['Container'],
    'saved_uis': <String>['chat_screen'],
  });
  final container = ProviderContainer(
    overrides: [
      sharedPreferencesProvider.overrideWithValue(prefs),
      adsEnabledProvider.overrideWithValue(false),
      appVersionRepositoryProvider.overrideWithValue(() async => '1.0.0+1'),
      deepLinkSourceProvider.overrideWithValue(createFakeDeepLinkSource()),
    ],
  );
  addTearDown(container.dispose);

  final (location, target) = screen;

  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: container,
      child: const FlutterGuideApp(),
    ),
  );
  container.read(appRouterProvider).go(location);
  await _frames(tester);

  if (target != null) {
    await tester.tap(target.first);
    await _frames(tester);
  }
}

/// Scrolls to the end, where rows are only built once reached.
Future<void> _scrollToEnd(WidgetTester tester) async {
  final scrollable = find.byWidgetPredicate(
    (widget) =>
        widget is Scrollable && widget.axisDirection == AxisDirection.down,
  );
  if (scrollable.evaluate().isEmpty) return;

  await tester.drag(
    scrollable.last,
    const Offset(0, -6000),
    warnIfMissed: false,
  );
  await _frames(tester);
}

/// Holds every screen to the accessibility guidelines, in both themes and at
/// the sizes that people read with.
void main() {
  setUpAll(_loadRoboto);

  for (final MapEntry(key: name, value: screen) in _screens.entries) {
    group(name, () {
      for (final themeMode in <ThemeMode>[ThemeMode.light, ThemeMode.dark]) {
        testWidgets('meets the guidelines, ${themeMode.name}', (tester) async {
          final semantics = tester.ensureSemantics();

          Future<void> check() async {
            await expectLater(tester, meetsGuideline(const _TapTargets()));
            await expectLater(
              tester,
              meetsGuideline(labeledTapTargetGuideline),
            );
            await expectLater(tester, meetsGuideline(const _Contrast()));
          }

          await _open(tester, screen, themeMode: themeMode);
          await check();
          await _scrollToEnd(tester);
          await check();

          semantics.dispose();
        });
      }

      testWidgets('fits text twice as large', (tester) async {
        tester.platformDispatcher.textScaleFactorTestValue = 2;
        addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

        await _open(tester, screen);
        await _scrollToEnd(tester);

        expect(tester.takeException(), isNull);
      });

      testWidgets('fits a small phone', (tester) async {
        await _open(tester, screen, size: const Size(320, 568));
        await _scrollToEnd(tester);

        expect(tester.takeException(), isNull);
      });
    });
  }
}
