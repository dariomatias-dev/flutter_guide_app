import 'package:flutter_guide/l10n/app_localizations.dart';
import 'package:flutter_guide/src/core/constants/shared_preferences_keys.dart';
import 'package:flutter_guide/src/core/di/shared_preferences_provider.dart';
import 'package:flutter_guide/src/features/code_theme_selector/domain/entities/code_theme.dart';
import 'package:flutter_guide/src/features/code_theme_selector/presentation/screens/code_theme_selector_screen.dart';
import 'package:flutter_guide/src/features/code_theme_selector/presentation/widgets/theme_preview_widget.dart';
import 'package:flutter_guide/src/features/code_theme_selector/presentation/widgets/theme_thumbnail_widget.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_syntax_highlighter/flutter_syntax_highlighter.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../../helpers/pump_app.dart';
import '../../../../../helpers/pump_router_app.dart';

void main() {
  late SharedPreferences prefs;

  setUp(() async {
    prefs = await createMockPrefs(<String, Object>{
      SharedPreferencesKeys.themeKey: ThemeMode.light.name,
    });
  });

  Future<AppLocalizations> pumpScreen(
    WidgetTester tester, {
    Size size = const Size(400, 800),
  }) async {
    tester.view
      ..physicalSize = size
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpApp(
      ProviderScope(
        overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
        child: const CodeThemeSelectorScreen(),
      ),
    );
    await tester.pumpAndSettle();

    return AppLocalizations.of(
      tester.element(find.byType(CodeThemeSelectorScreen)),
    );
  }

  Future<void> openTab(WidgetTester tester, String label) async {
    await tester.tap(find.text(label));
    await tester.pumpAndSettle();
  }

  ThemePreviewWidget previewOf(WidgetTester tester) =>
      tester.widget(find.byType(ThemePreviewWidget));

  /// Thumbnail of the theme called [name] in the strip.
  Finder thumbnail(String name) =>
      find.widgetWithText(ThemeThumbnailWidget, name);

  /// Scrolls to the theme called [name] and taps it.
  Future<void> pick(WidgetTester tester, String name) async {
    await tester.scrollUntilVisible(
      thumbnail(name),
      -80,
      scrollable: find.descendant(
        of: find.byType(ListView),
        matching: find.byType(Scrollable),
      ),
    );
    await tester.ensureVisible(thumbnail(name));
    await tester.pumpAndSettle();
    await tester.tap(thumbnail(name));
    await tester.pumpAndSettle();
  }

  group('CodeThemeSelectorScreen', () {
    testWidgets('previews the light theme in use', (tester) async {
      final l10n = await pumpScreen(tester);

      expect(find.text(l10n.selectCodeTheme), findsOneWidget);
      expect(previewOf(tester).themeSchema, SyntaxThemes.vsCodeLight);
      expect(previewOf(tester).code, sampleCode);
    });

    testWidgets('opens on the dark themes when the app is dark', (
      tester,
    ) async {
      prefs = await createMockPrefs(<String, Object>{
        SharedPreferencesKeys.themeKey: ThemeMode.dark.name,
      });
      await pumpScreen(tester);

      expect(previewOf(tester).themeSchema, SyntaxThemes.vsCodeDark);
    });

    testWidgets('opens with the theme in use in sight', (tester) async {
      final l10n = await pumpScreen(tester);
      await openTab(tester, l10n.dark);

      expect(thumbnail('VS Code Dark').hitTestable(), findsOneWidget);
      expect(
        tester.getSemantics(thumbnail('VS Code Dark')),
        isSemantics(
          label: 'VS Code Dark',
          isButton: true,
          isSelected: true,
          hasTapAction: true,
        ),
      );
    });

    testWidgets('scrolls the code', (tester) async {
      await pumpScreen(tester, size: const Size(400, 500));
      final code = find.byType(SyntaxHighlighter);
      final top = tester.getTopLeft(code).dy;

      await tester.drag(
        find.byType(ThemePreviewWidget),
        const Offset(0, -100),
      );
      await tester.pumpAndSettle();

      expect(tester.getTopLeft(code).dy, lessThan(top));
    });

    testWidgets('fits a short screen and a large text scale', (tester) async {
      tester.platformDispatcher.textScaleFactorTestValue = 2;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

      await pumpScreen(tester, size: const Size(800, 360));
      expect(tester.takeException(), isNull);

      await pumpScreen(tester);
      expect(tester.takeException(), isNull);
    });
  });

  group('CodeThemeSelectorScreen selection', () {
    testWidgets('applies, previews and persists a tapped theme', (
      tester,
    ) async {
      await pumpScreen(tester);

      await pick(tester, 'GitHub Light');

      expect(
        prefs.getString(SharedPreferencesKeys.codeLightThemeKey),
        'GitHub Light',
      );
      expect(previewOf(tester).themeSchema, SyntaxThemes.githubLight);
    });

    testWidgets('leaves the light theme untouched when picking a dark one', (
      tester,
    ) async {
      final l10n = await pumpScreen(tester);

      await openTab(tester, l10n.dark);
      await pick(tester, 'Dracula');

      expect(
        prefs.getString(SharedPreferencesKeys.codeDarkThemeKey),
        'Dracula',
      );
      expect(
        prefs.getString(SharedPreferencesKeys.codeLightThemeKey),
        isNull,
      );

      await openTab(tester, l10n.light);

      expect(previewOf(tester).themeSchema, SyntaxThemes.vsCodeLight);
    });

    testWidgets('restores the themes saved in a previous session', (
      tester,
    ) async {
      prefs = await createMockPrefs(<String, Object>{
        SharedPreferencesKeys.themeKey: ThemeMode.light.name,
        SharedPreferencesKeys.codeLightThemeKey: 'GitHub Light',
        SharedPreferencesKeys.codeDarkThemeKey: 'Dracula',
      });
      final l10n = await pumpScreen(tester);

      expect(previewOf(tester).themeSchema, SyntaxThemes.githubLight);

      await openTab(tester, l10n.dark);

      expect(previewOf(tester).themeSchema, SyntaxThemes.dracula);
    });

    testWidgets('falls back to the last theme for an unknown saved name', (
      tester,
    ) async {
      prefs = await createMockPrefs(<String, Object>{
        SharedPreferencesKeys.themeKey: ThemeMode.light.name,
        SharedPreferencesKeys.codeLightThemeKey: 'Nord',
      });
      await pumpScreen(tester);

      expect(
        previewOf(tester).themeSchema,
        CodeTheme.lightThemes.last.$2,
      );
    });
  });
}
