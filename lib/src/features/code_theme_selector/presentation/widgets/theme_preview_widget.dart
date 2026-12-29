import 'package:app_ui/app_ui.dart';
import 'package:flutter_guide/src/core/enums/theme_type_enum.dart';
import 'package:flutter_guide/src/features/code_theme_selector/domain/entities/code_theme.dart';
import 'package:flutter_syntax_highlighter/flutter_syntax_highlighter.dart';
import 'package:material_ui/material_ui.dart';

/// Source code painted with a syntax theme, filling the space it is given.
///
/// The highlighter ignores touches: it would otherwise keep the drags meant to
/// scroll the code.
class ThemePreviewWidget extends StatelessWidget {
  /// Creates a [ThemePreviewWidget].
  const ThemePreviewWidget({
    required this.themeSchema,
    required this.themeType,
    required this.code,
    super.key,
  });

  /// Syntax color scheme applied to [code].
  final SyntaxColorSchema themeSchema;

  /// Whether this is a light or dark theme.
  final ThemeType themeType;

  /// Source code to show.
  final String code;

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: ColoredBox(
        color: CodeTheme.backgroundOf(themeSchema),
        child: SizedBox.expand(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: IgnorePointer(
              child: MediaQuery.withNoTextScaling(
                child: SyntaxHighlighter(
                  code: code,
                  isDarkMode: themeType == ThemeType.dark,
                  fontSize: 14,
                  maxCharCount: 3,
                  lightColorSchema: themeSchema,
                  darkColorSchema: themeSchema,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
