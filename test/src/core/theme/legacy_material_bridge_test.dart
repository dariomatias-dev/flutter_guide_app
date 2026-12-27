// The bundled Material is what a package that has not migrated looks up.
// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart' as legacy;
import 'package:flutter_guide/l10n/app_localizations.dart';
import 'package:flutter_guide/src/core/constants/languages_app.dart';
import 'package:flutter_guide/src/core/theme/legacy_material_bridge.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets(
    'gives the bundled Material the theme, strings and messenger of the app',
    (tester) async {
      late BuildContext context;
      final theme = ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.teal,
          brightness: Brightness.dark,
        ),
      );

      await tester.pumpWidget(
        MaterialApp(
          theme: theme,
          locale: const Locale('pt'),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: LanguagesApp.localizationsDelegates,
          builder: LegacyMaterialBridge.builder,
          home: Builder(
            builder: (innerContext) {
              context = innerContext;

              return const SizedBox.shrink();
            },
          ),
        ),
      );

      final legacyTheme = legacy.Theme.of(context);

      expect(legacyTheme.brightness, Brightness.dark);
      expect(legacyTheme.colorScheme.primary, theme.colorScheme.primary);
      expect(
        legacy.MaterialLocalizations.of(context).cancelButtonLabel,
        'Cancelar',
      );
      expect(legacy.ScaffoldMessenger.maybeOf(context), isNotNull);

      expect(AppLocalizations.of(context).localeName, 'pt');
      expect(MaterialLocalizations.of(context).cancelButtonLabel, 'Cancelar');
    },
  );
}
