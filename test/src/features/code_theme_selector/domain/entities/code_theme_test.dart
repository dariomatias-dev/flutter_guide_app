import 'package:flutter_guide/src/features/code_theme_selector/domain/entities/code_theme.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

double _contrast(Color a, Color b) {
  final luminances = [a.computeLuminance(), b.computeLuminance()]..sort();

  return (luminances.last + 0.05) / (luminances.first + 0.05);
}

void main() {
  for (final (name, schema) in [
    ...CodeTheme.lightThemes,
    ...CodeTheme.darkThemes,
  ]) {
    test('$name reads well on its background', () {
      final background = CodeTheme.backgroundOf(schema);

      expect(_contrast(schema.baseStyle, background), greaterThan(4));
    });
  }

  test('backgrounds are as light or dark as their themes', () {
    for (final (_, schema) in CodeTheme.lightThemes) {
      expect(
        CodeTheme.backgroundOf(schema).computeLuminance(),
        greaterThan(0.8),
      );
    }
    for (final (_, schema) in CodeTheme.darkThemes) {
      expect(CodeTheme.backgroundOf(schema).computeLuminance(), lessThan(0.1));
    }
  });
}
