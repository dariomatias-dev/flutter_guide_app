import 'package:flutter/foundation.dart';
import 'package:flutter_guide/main.dart' as app;
import 'package:flutter_guide/src/core/shell/root_navigation.dart';
import 'package:flutter_guide/src/core/widgets/app_failure_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:material_ui/material_ui.dart';

import '../support/app_driver.dart';

/// The real `main`, which every other scenario bypasses to stay offline.
void startupScenarios() {
  group('startup', () {
    testWidgets('main reaches the home screen with ads on', (tester) async {
      final onError = FlutterError.onError;
      final onPlatformError = PlatformDispatcher.instance.onError;
      final errorBuilder = ErrorWidget.builder;

      try {
        await app.main();

        final driver = AppDriver(tester);
        await driver.waitFor(find.byType(RootNavigation));

        expect(find.byType(AppFailureScreen), findsNothing);

        await tester.runAsync(
          () => MobileAds.instance.getVersionString().timeout(
            const Duration(seconds: 30),
          ),
        );
        await driver.openSettingsTab();

        expect(find.text(driver.l10n.codeTheme), findsOneWidget);
      } finally {
        FlutterError.onError = onError;
        PlatformDispatcher.instance.onError = onPlatformError;
        ErrorWidget.builder = errorBuilder;
      }
    });
  });
}
