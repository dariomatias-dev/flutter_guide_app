import 'package:flutter_syntax_highlighter/flutter_syntax_highlighter.dart';
import 'package:material_ui/material_ui.dart' show Color;

/// The selected syntax color schemes for light and dark mode.
class CodeTheme {
  /// Creates a [CodeTheme].
  const CodeTheme({
    required this.selectedLightTheme,
    required this.selectedDarkTheme,
  });

  /// Syntax color scheme used in light mode.
  final SyntaxColorSchema selectedLightTheme;

  /// Syntax color scheme used in dark mode.
  final SyntaxColorSchema selectedDarkTheme;

  /// Available light themes as `(name, schema)` pairs.
  static final lightThemes = <(String, SyntaxColorSchema)>[
    ('A11y Light', SyntaxThemes.a11yLight),
    ('Android Studio Light', SyntaxThemes.androidstudioLight),
    ('Atom One Light', SyntaxThemes.atomOneLight),
    ('Light High Contrast', SyntaxThemes.lightHighContrast),
    ('GitHub Light', SyntaxThemes.githubLight),
    ('Solarized Light', SyntaxThemes.solarizedLight),
    ('StackOverflow Light', SyntaxThemes.stackoverflowLight),
    ('VS Code Light', SyntaxThemes.vsCodeLight),
    ('Xcode Light', SyntaxThemes.xcodeLight),
  ];

  /// Available dark themes as `(name, schema)` pairs.
  static final darkThemes = <(String, SyntaxColorSchema)>[
    ('A11y Dark', SyntaxThemes.a11yDark),
    ('Android Studio Dark', SyntaxThemes.androidstudioDark),
    ('Atom One Dark', SyntaxThemes.atomOneDark),
    ('Cobalt2', SyntaxThemes.cobalt2),
    ('Dark High Contrast', SyntaxThemes.darkHighContrast),
    ('Dracula', SyntaxThemes.dracula),
    ('GitHub Dark', SyntaxThemes.githubDark),
    ('Material Oceanic', SyntaxThemes.materialOceanic),
    ('Monokai', SyntaxThemes.monokai),
    ('Night Owl', SyntaxThemes.nightOwl),
    ('Nord', SyntaxThemes.nord),
    ('One Dark Pro', SyntaxThemes.oneDarkPro),
    ('Panda Syntax', SyntaxThemes.pandaSyntax),
    ('Solarized Dark', SyntaxThemes.solarizedDark),
    ('StackOverflow Dark', SyntaxThemes.stackoverflowDark),
    ('Synthwave 84', SyntaxThemes.synthwave84),
    ('VS Code Dark', SyntaxThemes.vsCodeDark),
    ('Xcode Dark', SyntaxThemes.xcodeDark),
  ];

  static final _backgrounds = <SyntaxColorSchema, Color>{
    SyntaxThemes.a11yLight: const Color(0xFFFEFEFE),
    SyntaxThemes.androidstudioLight: const Color(0xFFFFFFFF),
    SyntaxThemes.atomOneLight: const Color(0xFFFAFAFA),
    SyntaxThemes.lightHighContrast: const Color(0xFFFFFFFF),
    SyntaxThemes.githubLight: const Color(0xFFFFFFFF),
    SyntaxThemes.solarizedLight: const Color(0xFFFDF6E3),
    SyntaxThemes.stackoverflowLight: const Color(0xFFF6F6F6),
    SyntaxThemes.vsCodeLight: const Color(0xFFFFFFFF),
    SyntaxThemes.xcodeLight: const Color(0xFFFFFFFF),
    SyntaxThemes.a11yDark: const Color(0xFF2B2B2B),
    SyntaxThemes.androidstudioDark: const Color(0xFF282B2E),
    SyntaxThemes.atomOneDark: const Color(0xFF282C34),
    SyntaxThemes.cobalt2: const Color(0xFF193549),
    SyntaxThemes.darkHighContrast: const Color(0xFF000000),
    SyntaxThemes.dracula: const Color(0xFF282A36),
    SyntaxThemes.githubDark: const Color(0xFF0D1117),
    SyntaxThemes.materialOceanic: const Color(0xFF263238),
    SyntaxThemes.monokai: const Color(0xFF272822),
    SyntaxThemes.nightOwl: const Color(0xFF011627),
    SyntaxThemes.nord: const Color(0xFF2E3440),
    SyntaxThemes.oneDarkPro: const Color(0xFF282C34),
    SyntaxThemes.pandaSyntax: const Color(0xFF292A2B),
    SyntaxThemes.solarizedDark: const Color(0xFF002B36),
    SyntaxThemes.stackoverflowDark: const Color(0xFF1C1B1B),
    SyntaxThemes.synthwave84: const Color(0xFF262335),
    SyntaxThemes.vsCodeDark: const Color(0xFF1E1E1E),
    SyntaxThemes.xcodeDark: const Color(0xFF292A30),
  };

  /// The editor background that [schema] was designed for.
  ///
  /// The highlighter package only ships the colors of the text.
  static Color backgroundOf(SyntaxColorSchema schema) => _backgrounds[schema]!;
}
