import 'dart:ui';

import 'package:flutter_guide/src/core/shell/widgets/bottom_navigation_bar/navigation_bar_widget.dart';
import 'package:material_ui/material_ui.dart';

/// Edge-to-edge, translucent bottom bar wrapping the [NavigationBarWidget].
///
/// Sits flush with the screen's bottom edge and pads itself above the system
/// inset (the iOS home indicator, Android's gesture or 3-button bar), so the
/// bar's own measured height is the whole space content must clear.
///
/// Content scrolls under it, so its fill is blurred and partly transparent.
class BottomNavigationBarWidget extends StatelessWidget {
  /// Creates a [BottomNavigationBarWidget].
  const BottomNavigationBarWidget({
    required this.screenIndex,
    required this.updateScreenIndex,
    required this.getBottomNavigationBarName,
    super.key,
  });

  /// Index of the currently selected screen.
  final int screenIndex;

  /// Called with the new index when the selection changes.
  final void Function(
    int value,
  )
  updateScreenIndex;

  /// Returns the label for the tab at the given index.
  final String Function(
    int index,
  )
  getBottomNavigationBarName;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 24, sigmaY: 24),
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: colorScheme.surface.withAlpha(220),
            border: Border(
              top: BorderSide(
                color: colorScheme.outlineVariant.withAlpha(120),
                width: 0.5,
              ),
            ),
          ),
          child: SafeArea(
            top: false,
            child: NavigationBarWidget(
              screenIndex: screenIndex,
              updateScreenIndex: updateScreenIndex,
              getBottomNavigationBarName: getBottomNavigationBarName,
            ),
          ),
        ),
      ),
    );
  }
}
