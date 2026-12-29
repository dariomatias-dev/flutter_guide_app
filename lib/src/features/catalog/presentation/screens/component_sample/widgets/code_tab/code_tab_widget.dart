import 'package:flutter_guide/src/core/di/theme_notifier_provider.dart';
import 'package:flutter_guide/src/features/catalog/presentation/screens/component_sample/widgets/code_tab/code_tab_controller.dart';
import 'package:flutter_guide/src/features/code_theme_selector/domain/entities/code_theme.dart';
import 'package:flutter_guide/src/features/code_theme_selector/presentation/providers/code_theme_view_model_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_syntax_highlighter/flutter_syntax_highlighter.dart';
import 'package:material_ui/material_ui.dart';

/// Tab showing the sample's source code, lazily loaded and syntax highlighted.
///
/// Lines never wrap: a wrapped one can leave its indentation alone on the first
/// row, which reads as a blank line in the source.
class CodeTabWidget extends ConsumerStatefulWidget {
  /// Creates a [CodeTabWidget].
  const CodeTabWidget({
    required this.lineCountNotifier,
    required this.getChunck,
    required this.fontSizeNotifier,
    super.key,
  });

  /// Notifier holding the total number of source lines.
  final ValueNotifier<int> lineCountNotifier;

  /// Returns the chunk of source lines at a given index.
  final List<String> Function(
    int index,
  )
  getChunck;

  /// Notifier holding the current code font size.
  final ValueNotifier<double> fontSizeNotifier;

  @override
  ConsumerState<CodeTabWidget> createState() => _CodeTabWidgetState();
}

class _CodeTabWidgetState extends ConsumerState<CodeTabWidget> {
  late final _controller = CodeTabController(
    getChunck: widget.getChunck,
  );

  @override
  void dispose() {
    _controller.dispose();

    super.dispose();
  }

  /// Characters of room to reserve for the line numbers.
  ///
  /// The highlighter assumes narrow digits and ignores the text scale, so the
  /// widest number's length alone leaves the gutter too tight: it is scaled,
  /// plus one character of slack for fonts with wider digits.
  int _gutterCharCount(BuildContext context, double fontSize) {
    final digits = widget.lineCountNotifier.value.toString().length;
    final scale = MediaQuery.textScalerOf(context).scale(fontSize) / fontSize;

    return (digits * scale).ceil() + 1;
  }

  @override
  Widget build(BuildContext context) {
    final isDark = ref.watch(themeNotifierProvider) == ThemeMode.dark;
    final codeTheme = ref.watch(codeThemeViewModelProvider);

    ref.listen(themeNotifierProvider, (_, _) {
      _controller.onThemeChanged();
    });

    return Theme(
      data: Theme.of(context).copyWith(
        bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          selectedItemColor: Colors.white,
        ),
      ),
      child: ColoredBox(
        color: CodeTheme.backgroundOf(
          isDark ? codeTheme.selectedDarkTheme : codeTheme.selectedLightTheme,
        ),
        child: ScrollConfiguration(
          behavior: ScrollConfiguration.of(context).copyWith(
            scrollbars: false,
          ),
          child: ValueListenableBuilder<String>(
            valueListenable: _controller.codeNotifier,
            builder: (context, codeString, child) {
              return LayoutBuilder(
                builder: (context, constraints) {
                  return SingleChildScrollView(
                    controller: _controller.scrollController,
                    padding: const EdgeInsets.only(top: 16, bottom: 96),
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: ConstrainedBox(
                        constraints: BoxConstraints(
                          minWidth: constraints.maxWidth,
                        ),
                        child: IntrinsicWidth(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 6),
                            child: ValueListenableBuilder<double>(
                              valueListenable: widget.fontSizeNotifier,
                              builder: (context, fontSize, child) {
                                return DefaultTextStyle.merge(
                                  style: TextStyle(fontSize: fontSize),
                                  softWrap: false,
                                  child: SyntaxHighlighter(
                                    code: codeString,
                                    isDarkMode: isDark,
                                    maxCharCount: _gutterCharCount(
                                      context,
                                      fontSize,
                                    ),
                                    fontSize: fontSize,
                                    lightColorSchema:
                                        codeTheme.selectedLightTheme,
                                    darkColorSchema:
                                        codeTheme.selectedDarkTheme,
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }
}
