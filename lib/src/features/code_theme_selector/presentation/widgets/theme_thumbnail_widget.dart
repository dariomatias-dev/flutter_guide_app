import 'package:app_ui/app_ui.dart';
import 'package:flutter_guide/src/features/code_theme_selector/domain/entities/code_theme.dart';
import 'package:flutter_syntax_highlighter/flutter_syntax_highlighter.dart';
import 'package:material_ui/material_ui.dart';

/// Swatch of a syntax theme, in its own colors, above its name.
class ThemeThumbnailWidget extends StatelessWidget {
  /// Creates a [ThemeThumbnailWidget].
  const ThemeThumbnailWidget({
    required this.name,
    required this.themeSchema,
    required this.isSelected,
    required this.onTap,
    super.key,
  });

  /// Width of the thumbnail.
  static const double width = 88;

  /// Height of the swatch, without the name.
  static const double swatchHeight = 60;

  /// Name of the theme.
  final String name;

  /// Syntax color scheme the colors come from.
  final SyntaxColorSchema themeSchema;

  /// Whether this is the theme in use.
  final bool isSelected;

  /// Called when the thumbnail is tapped.
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Semantics(
      container: true,
      button: true,
      selected: isSelected,
      inMutuallyExclusiveGroup: true,
      label: name,
      onTap: onTap,
      excludeSemantics: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: SizedBox(
          width: width,
          child: Column(
            children: <Widget>[
              Material(
                color: CodeTheme.backgroundOf(themeSchema),
                clipBehavior: Clip.antiAlias,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppRadius.medium),
                  side: BorderSide(
                    color: isSelected
                        ? colorScheme.primary
                        : colorScheme.outlineVariant,
                    width: isSelected ? 2.5 : 1,
                  ),
                ),
                child: InkWell(
                  onTap: onTap,
                  child: SizedBox(
                    width: width,
                    height: swatchHeight,
                    child: Center(
                      child: Text.rich(
                        TextSpan(
                          children: <InlineSpan>[
                            for (final (letter, color) in <(String, Color)>[
                              ('A', themeSchema.keywordStyle),
                              ('b', themeSchema.typeStyle),
                              ('c', themeSchema.stringStyle),
                            ])
                              TextSpan(
                                text: letter,
                                style: TextStyle(color: color),
                              ),
                          ],
                        ),
                        textScaler: TextScaler.noScaling,
                        style: theme.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                name,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: theme.textTheme.labelSmall?.copyWith(
                  height: 1.3,
                  letterSpacing: 0,
                  color: isSelected
                      ? colorScheme.primary
                      : colorScheme.onSurfaceVariant,
                  fontWeight: isSelected ? FontWeight.w700 : null,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
