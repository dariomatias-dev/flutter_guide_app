import 'package:app_ui/src/tokens/app_radius.dart';
import 'package:app_ui/src/tokens/app_spacing.dart';
import 'package:material_ui/material_ui.dart';

/// A segmented [TabBar]: a rounded track with a pill over the selected tab.
///
/// Its colors, label styles and indicator come from the `TabBarTheme` of the
/// app.
class DefaultTabBarWidget extends StatelessWidget
    implements PreferredSizeWidget {
  /// Creates a [DefaultTabBarWidget].
  const DefaultTabBarWidget({
    required this.onTap,
    required this.tabs,
    super.key,
    this.controller,
  });

  /// Optional controller driving the tab selection.
  final TabController? controller;

  /// Called with the tapped tab index.
  final void Function(
    int value,
  )
  onTap;

  /// The tabs to display.
  final List<Widget> tabs;

  @override
  Size get preferredSize {
    return const Size.fromHeight(
      kToolbarHeight,
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: preferredSize.height,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.xs,
        ),
        child: Material(
          color: Theme.of(context).colorScheme.surfaceContainerHigh,
          borderRadius: BorderRadius.circular(AppRadius.full),
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.xxs * 2),
            child: TabBar(
              controller: controller,
              onTap: onTap,
              splashBorderRadius: BorderRadius.circular(AppRadius.full),
              tabs: tabs,
            ),
          ),
        ),
      ),
    );
  }
}
