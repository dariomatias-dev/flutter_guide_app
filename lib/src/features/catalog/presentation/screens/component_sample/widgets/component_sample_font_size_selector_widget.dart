import 'package:flutter_guide/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';

/// Floating pill to decrease or increase the code font size, showing the
/// current size between the two actions.
class ComponentSampleFontSizeSelectorWidget extends StatelessWidget {
  /// Creates a [ComponentSampleFontSizeSelectorWidget].
  const ComponentSampleFontSizeSelectorWidget({
    required this.fontSize,
    required this.onDecrease,
    required this.onIncrease,
    super.key,
  });

  /// Current code font size.
  final double fontSize;

  /// Called to decrease the size, or `null` at the minimum.
  final VoidCallback? onDecrease;

  /// Called to increase the size, or `null` at the maximum.
  final VoidCallback? onIncrease;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final appLocalizations = AppLocalizations.of(context);

    return Material(
      color: colorScheme.surfaceContainerHighest,
      elevation: 3,
      shape: StadiumBorder(
        side: BorderSide(color: colorScheme.outlineVariant),
      ),
      clipBehavior: Clip.antiAlias,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          IconButton(
            onPressed: onDecrease,
            tooltip: appLocalizations.decreaseFontSize,
            color: colorScheme.primary,
            icon: const Icon(Icons.text_decrease_rounded, size: 20),
          ),
          ConstrainedBox(
            constraints: const BoxConstraints(minWidth: 24),
            child: Text(
              fontSize.toStringAsFixed(0),
              textAlign: TextAlign.center,
              style: theme.textTheme.titleSmall,
            ),
          ),
          IconButton(
            onPressed: onIncrease,
            tooltip: appLocalizations.increaseFontSize,
            color: colorScheme.primary,
            icon: const Icon(Icons.text_increase_rounded, size: 20),
          ),
        ],
      ),
    );
  }
}
