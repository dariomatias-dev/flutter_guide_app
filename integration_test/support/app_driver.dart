import 'package:app_ui/app_ui.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_guide/l10n/app_localizations.dart';
import 'package:flutter_guide/src/core/constants/languages_app.dart';
import 'package:flutter_guide/src/core/constants/shared_preferences_keys.dart';
import 'package:flutter_guide/src/core/di/ads_enabled_provider.dart';
import 'package:flutter_guide/src/core/di/deep_link_source_provider.dart';
import 'package:flutter_guide/src/core/di/shared_preferences_provider.dart';
import 'package:flutter_guide/src/core/services/deep_link_source.dart';
import 'package:flutter_guide/src/core/shell/widgets/bottom_navigation_bar/navigation_bar_widget.dart';
import 'package:flutter_guide/src/flutter_guide_app.dart';
import 'package:flutter_guide/src/shared/widgets/card_widget/card_widget.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../test/helpers/fake_deep_link_source.dart';

/// Launches the app on a device and drives it the way a person would.
///
/// Every integration test goes through this class, so how to wait for a
/// screen, or what a launch overrides, is decided in one place.
class AppDriver {
  /// Creates an [AppDriver] on top of [tester].
  AppDriver(this.tester);

  /// The tester of the running test.
  final WidgetTester tester;

  /// The strings of the language on screen.
  AppLocalizations get l10n =>
      AppLocalizations.of(tester.element(find.byType(Scaffold).first));

  /// Starts the app from scratch, with no saved preference but the language
  /// and the theme.
  ///
  /// Both are read once, when the scope first builds, so they are set before
  /// the launch: otherwise the run depends on the locale of the device.
  Future<void> launch({
    String language = LanguagesApp.en,
    ThemeMode theme = ThemeMode.light,
    DeepLinkSource? links,
  }) async {
    final preferences = await SharedPreferences.getInstance();

    await preferences.clear();
    await preferences.setString(SharedPreferencesKeys.themeKey, theme.name);
    await preferences.setString(SharedPreferencesKeys.languageKey, language);

    await relaunch(links: links);
  }

  /// Starts the app again, keeping what the last run saved.
  ///
  /// Ads are off, since they need the network and never settle. Links come
  /// from [links] only: the real source answers from the Intent history of
  /// the device, which can redeliver a link from an earlier run.
  Future<void> relaunch({DeepLinkSource? links}) async {
    await dotenv.load(isOptional: true);

    final container = ProviderContainer(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(
          await SharedPreferences.getInstance(),
        ),
        adsEnabledProvider.overrideWithValue(false),
        deepLinkSourceProvider.overrideWithValue(
          links ?? createFakeDeepLinkSource(),
        ),
      ],
    );
    addTearDown(container.dispose);

    await tester.pumpWidget(
      UncontrolledProviderScope(
        key: UniqueKey(),
        container: container,
        child: const FlutterGuideApp(),
      ),
    );
    await waitFor(find.byType(Scaffold));
    await settle();
  }

  /// Pumps until the app stops scheduling frames, for up to [limit].
  ///
  /// `pumpAndSettle` throws when something animates forever, such as the
  /// progress indicator of an ad that is loading. Here that only costs the
  /// whole [limit].
  Future<void> settle({Duration limit = const Duration(seconds: 3)}) async {
    final deadline = DateTime.now().add(limit);

    var quietPumps = 0;

    while (quietPumps < 3 && DateTime.now().isBefore(deadline)) {
      await tester.pump(const Duration(milliseconds: 100));
      quietPumps = tester.binding.hasScheduledFrame ? 0 : quietPumps + 1;
    }
  }

  /// Pumps until [finder] matches, and fails after [timeout].
  ///
  /// The emulator in CI can take much longer than a local device to paint
  /// the first frame, so the wait is on the widget and not on a fixed time.
  /// The tree is printed on failure, to show what was on screen instead.
  Future<void> waitFor(
    Finder finder, {
    Duration timeout = const Duration(seconds: 15),
  }) async {
    final deadline = DateTime.now().add(timeout);

    while (finder.evaluate().isEmpty) {
      if (DateTime.now().isAfter(deadline)) {
        final restore = debugPrint;
        debugPrint = debugPrintSynchronously;
        debugDumpApp();
        debugPrint = restore;

        fail('Timed out after $timeout waiting for $finder');
      }

      await tester.pump(const Duration(milliseconds: 100));
    }
  }

  /// Waits for [finder], taps it, then settles.
  Future<void> tap(Finder finder) async {
    await waitFor(finder);
    await tester.tap(finder);
    await settle();
  }

  /// Taps the back button of the current screen.
  Future<void> goBack() => tap(find.byType(BackButtonWidget).last);

  /// Opens the tab of the bottom bar that shows [icon] while unselected.
  Future<void> openTab(IconData icon) => tap(
    find.descendant(
      of: find.byType(NavigationBarWidget),
      matching: find.byIcon(icon),
    ),
  );

  /// Opens the tab with the widgets and the functions.
  Future<void> openElementsTab() => openTab(Icons.widgets_outlined);

  /// Opens the tab with the packages.
  Future<void> openPackagesTab() => openTab(Icons.archive_outlined);

  /// Opens the settings tab.
  Future<void> openSettingsTab() => openTab(Icons.settings_outlined);

  /// The catalog row of the component called [name].
  Finder component(String name) => find.byWidgetPredicate(
    (widget) => widget is CardWidget && widget.componentName == name,
    description: 'catalog row of $name',
  );
}
