import 'dart:async';

import 'package:app_ui/app_ui.dart';
import 'package:flutter_guide/l10n/app_localizations.dart';
import 'package:flutter_guide/src/core/di/theme_notifier_provider.dart';
import 'package:flutter_guide/src/core/enums/theme_type_enum.dart';
import 'package:flutter_guide/src/features/code_theme_selector/domain/entities/code_theme.dart';
import 'package:flutter_guide/src/features/code_theme_selector/presentation/providers/code_theme_view_model_provider.dart';
import 'package:flutter_guide/src/features/code_theme_selector/presentation/widgets/theme_picker_widget.dart';
import 'package:flutter_guide/src/shared/widgets/standard_app_bar_widget.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Code snippet shown in the theme preview.
///
/// Has a comment, a string and a number, so every main color of a theme shows.
const sampleCode = r'''
import 'package:flutter/material.dart';

/// Counts how many times it was tapped.
class Counter extends StatefulWidget {
  const Counter({super.key});

  @override
  State<Counter> createState() => _State();
}

class _State extends State<Counter> {
  int count = 0;

  void increment() {
    setState(() => count++);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text('Tapped $count times'),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: increment,
        child: const Icon(Icons.add),
      ),
    );
  }
}''';

/// Screen letting the user pick light and dark code syntax themes.
///
/// It opens on the themes that match the app.
class CodeThemeSelectorScreen extends ConsumerStatefulWidget {
  /// Creates a [CodeThemeSelectorScreen].
  const CodeThemeSelectorScreen({super.key});

  @override
  ConsumerState<CodeThemeSelectorScreen> createState() =>
      _CodeThemeSelectorScreenState();
}

class _CodeThemeSelectorScreenState
    extends ConsumerState<CodeThemeSelectorScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();

    _tabController = TabController(
      length: 2,
      initialIndex: ref.read(themeNotifierProvider) == ThemeMode.dark ? 1 : 0,
      vsync: this,
    );
  }

  @override
  void dispose() {
    _tabController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context);
    final codeTheme = ref.watch(codeThemeViewModelProvider);

    return Scaffold(
      appBar: StandardAppBarWidget(
        title: Text(
          appLocalizations.selectCodeTheme,
        ),
        bottom: DefaultTabBarWidget(
          onTap: (value) {},
          controller: _tabController,
          tabs: <Widget>[
            Tab(
              text: appLocalizations.light,
            ),
            Tab(
              text: appLocalizations.dark,
            ),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: <Widget>[
          ThemePickerWidget(
            themes: CodeTheme.lightThemes,
            themeType: ThemeType.light,
            selectedSchema: codeTheme.selectedLightTheme,
            onThemeSelected: (name, schema) {
              unawaited(
                ref
                    .read(codeThemeViewModelProvider.notifier)
                    .updateTheme(
                      name: name,
                      schema: schema,
                      isDark: false,
                    ),
              );
            },
            previewCode: sampleCode,
          ),
          ThemePickerWidget(
            themes: CodeTheme.darkThemes,
            themeType: ThemeType.dark,
            selectedSchema: codeTheme.selectedDarkTheme,
            onThemeSelected: (name, schema) {
              unawaited(
                ref
                    .read(codeThemeViewModelProvider.notifier)
                    .updateTheme(
                      name: name,
                      schema: schema,
                      isDark: true,
                    ),
              );
            },
            previewCode: sampleCode,
          ),
        ],
      ),
    );
  }
}
