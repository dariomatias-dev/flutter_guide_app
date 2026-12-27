import 'package:app_ui/app_ui.dart';
import 'package:material_ui/material_ui.dart';

/// Type scale shared by both themes.
///
/// Named after the [TextTheme] roles they replace at each call site. Color
/// stays out of it: [ThemeData] fills it in per brightness, and a widget that
/// needs a different role applies it with `copyWith`.
const _textTheme = TextTheme(
  headlineSmall: TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.4,
    height: 1.25,
  ),
  titleLarge: TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.2,
  ),
  titleMedium: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
  titleSmall: TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
  bodyLarge: TextStyle(fontSize: 16, fontWeight: FontWeight.w400),
  bodyMedium: TextStyle(fontSize: 14),
  bodySmall: TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
  labelLarge: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
  labelMedium: TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.6,
  ),
  labelSmall: TextStyle(fontSize: 10, fontWeight: FontWeight.w600),
);

/// Builds the app theme for [brightness] from the brand seed.
///
/// Every color is a role of one seeded scheme, so light and dark stay
/// related, and widgets read roles (`onSurfaceVariant`, `primaryContainer`)
/// instead of picking shades of their own.
ThemeData _buildTheme(Brightness brightness) {
  final colorScheme = ColorScheme.fromSeed(
    seedColor: FlutterGuideColors.brand,
    brightness: brightness,
  );

  final inputBorder = OutlineInputBorder(
    borderRadius: BorderRadius.circular(AppRadius.medium),
    borderSide: BorderSide.none,
  );

  return ThemeData(
    brightness: brightness,
    colorScheme: colorScheme,
    textTheme: _textTheme,
    scaffoldBackgroundColor: colorScheme.surface,
    appBarTheme: AppBarTheme(
      backgroundColor: colorScheme.surface,
      foregroundColor: colorScheme.onSurface,
      surfaceTintColor: Colors.transparent,
      scrolledUnderElevation: 0,
      titleTextStyle: _textTheme.titleMedium?.copyWith(
        color: colorScheme.onSurface,
      ),
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: colorScheme.surfaceContainerHigh,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.extraLarge),
      ),
    ),
    popupMenuTheme: PopupMenuThemeData(
      color: colorScheme.surfaceContainerHigh,
      surfaceTintColor: Colors.transparent,
      iconColor: colorScheme.onSurfaceVariant,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.small),
      ),
    ),
    snackBarTheme: SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.small),
      ),
    ),
    tabBarTheme: TabBarThemeData(
      labelColor: colorScheme.onPrimaryContainer,
      unselectedLabelColor: colorScheme.onSurfaceVariant,
      labelStyle: _textTheme.titleSmall,
      unselectedLabelStyle: _textTheme.titleSmall?.copyWith(
        fontWeight: FontWeight.w500,
      ),
      indicatorSize: TabBarIndicatorSize.tab,
      indicator: BoxDecoration(
        color: colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(AppRadius.full),
      ),
      dividerHeight: 0,
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: colorScheme.surfaceContainerHigh,
      prefixIconColor: colorScheme.onSurfaceVariant,
      suffixIconColor: colorScheme.onSurfaceVariant,
      hintStyle: _textTheme.bodyMedium?.copyWith(
        color: colorScheme.onSurfaceVariant,
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
      border: inputBorder,
      enabledBorder: inputBorder,
      focusedBorder: inputBorder.copyWith(
        borderSide: BorderSide(color: colorScheme.primary, width: 1.5),
      ),
    ),
    dividerTheme: DividerThemeData(
      color: colorScheme.outlineVariant.withAlpha(140),
      thickness: 1,
      space: 1,
    ),
  );
}

/// The app's light [ThemeData].
final ThemeData lightMode = _buildTheme(Brightness.light);

/// The app's dark [ThemeData].
final ThemeData darkMode = _buildTheme(Brightness.dark);
