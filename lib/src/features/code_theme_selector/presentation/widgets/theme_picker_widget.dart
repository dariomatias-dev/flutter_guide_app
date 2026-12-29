import 'package:app_ui/app_ui.dart';
import 'package:flutter_guide/src/core/enums/theme_type_enum.dart';
import 'package:flutter_guide/src/features/code_theme_selector/presentation/widgets/theme_preview_widget.dart';
import 'package:flutter_guide/src/features/code_theme_selector/presentation/widgets/theme_thumbnail_widget.dart';
import 'package:flutter_syntax_highlighter/flutter_syntax_highlighter.dart';
import 'package:material_ui/material_ui.dart';

/// Source code in the theme in use, above a strip of the themes to pick from.
class ThemePickerWidget extends StatefulWidget {
  /// Creates a [ThemePickerWidget].
  const ThemePickerWidget({
    required this.themes,
    required this.themeType,
    required this.selectedSchema,
    required this.onThemeSelected,
    required this.previewCode,
    super.key,
  });

  /// Themes to pick from as `(name, schema)` pairs.
  final List<(String, SyntaxColorSchema)> themes;

  /// Whether these are light or dark themes.
  final ThemeType themeType;

  /// Schema currently selected.
  final SyntaxColorSchema selectedSchema;

  /// Called with the chosen theme's name and schema.
  final void Function(
    String name,
    SyntaxColorSchema schema,
  )
  onThemeSelected;

  /// Source code shown in the preview.
  final String previewCode;

  @override
  State<ThemePickerWidget> createState() => _ThemePickerWidgetState();
}

class _ThemePickerWidgetState extends State<ThemePickerWidget> {
  static const double _itemExtent = ThemeThumbnailWidget.width + AppSpacing.md;

  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _scrollController.jumpTo(_centeredOffset());
    });
  }

  @override
  void didUpdateWidget(ThemePickerWidget oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.selectedSchema != widget.selectedSchema) {
      _scrollController.animateTo(
        _centeredOffset(),
        duration: Durations.medium2,
        curve: Curves.easeOutCubic,
      );
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();

    super.dispose();
  }

  /// Scroll offset that puts the selected theme in the middle of the strip.
  double _centeredOffset() {
    final position = _scrollController.position;
    final index = widget.themes.indexWhere(
      (theme) => theme.$2 == widget.selectedSchema,
    );
    final center = AppSpacing.sm + (index + 0.5) * _itemExtent;

    return (center - position.viewportDimension / 2).clamp(
      0,
      position.maxScrollExtent,
    );
  }

  @override
  Widget build(BuildContext context) {
    final namesHeight = MediaQuery.textScalerOf(context).scale(32);

    return Column(
      children: <Widget>[
        const SizedBox(height: AppSpacing.md),
        Expanded(
          child: ThemePreviewWidget(
            themeSchema: widget.selectedSchema,
            themeType: widget.themeType,
            code: widget.previewCode,
          ),
        ),
        Padding(
          padding: EdgeInsets.only(
            top: AppSpacing.lg,
            bottom: AppSpacing.md + MediaQuery.paddingOf(context).bottom,
          ),
          child: SizedBox(
            height:
                ThemeThumbnailWidget.swatchHeight + AppSpacing.xs + namesHeight,
            child: ListView.builder(
              controller: _scrollController,
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
              itemExtent: _itemExtent,
              itemCount: widget.themes.length,
              itemBuilder: (context, index) {
                final (name, schema) = widget.themes[index];

                return Center(
                  child: ThemeThumbnailWidget(
                    name: name,
                    themeSchema: schema,
                    isSelected: schema == widget.selectedSchema,
                    onTap: () => widget.onThemeSelected(name, schema),
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}
