import 'package:app_ui/app_ui.dart';
import 'package:material_ui/material_ui.dart';

/// Outlined at rest, filled when selected: shape as well as color marks the
/// current tab.
const _icons = <({IconData rest, IconData selected})>[
  (rest: Icons.home_outlined, selected: Icons.home_rounded),
  (rest: Icons.widgets_outlined, selected: Icons.widgets_rounded),
  (rest: Icons.archive_outlined, selected: Icons.archive_rounded),
  (rest: Icons.settings_outlined, selected: Icons.settings_rounded),
];

/// Swipeable row of the shell's tabs, each an icon over its label.
class NavigationBarWidget extends StatefulWidget {
  /// Creates a [NavigationBarWidget].
  const NavigationBarWidget({
    required this.screenIndex,
    required this.updateScreenIndex,
    required this.getBottomNavigationBarName,
    super.key,
  });

  /// Index of the currently selected screen.
  final int screenIndex;

  /// Called with the new index when the selection changes.
  final void Function(int newIndex) updateScreenIndex;

  /// Returns the label for the tab at the given index.
  final String Function(int index) getBottomNavigationBarName;

  @override
  State<NavigationBarWidget> createState() => _NavigationBarWidgetState();
}

class _NavigationBarWidgetState extends State<NavigationBarWidget> {
  void _onSwipe(DragEndDetails details) {
    final velocity = details.primaryVelocity ?? 0;
    final lastIndex = _icons.length - 1;
    final current = widget.screenIndex;

    if (velocity < -100 && current < lastIndex) {
      widget.updateScreenIndex(current + 1);
    } else if (velocity > 100 && current > 0) {
      widget.updateScreenIndex(current - 1);
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onHorizontalDragEnd: _onSwipe,
      child: Row(
        children: List.generate(_icons.length, (index) {
          return Expanded(
            child: _NavigationItem(
              icon: index == widget.screenIndex
                  ? _icons[index].selected
                  : _icons[index].rest,
              label: widget.getBottomNavigationBarName(index),
              selected: index == widget.screenIndex,
              onTap: () => widget.updateScreenIndex(index),
            ),
          );
        }),
      ),
    );
  }
}

class _NavigationItem extends StatelessWidget {
  const _NavigationItem({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return MergeSemantics(
      child: Semantics(
        button: true,
        selected: selected,
        child: InkResponse(
          onTap: onTap,
          highlightShape: BoxShape.rectangle,
          containedInkWell: true,
          splashColor: Colors.transparent,
          highlightColor: Colors.transparent,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                AnimatedContainer(
                  duration: AppDurations.fast,
                  curve: Curves.easeOut,
                  width: 56,
                  height: 30,
                  decoration: BoxDecoration(
                    color: selected
                        ? colorScheme.primaryContainer
                        : colorScheme.primaryContainer.withAlpha(0),
                    borderRadius: BorderRadius.circular(AppRadius.full),
                  ),
                  child: Icon(
                    icon,
                    size: 22,
                    color: selected
                        ? colorScheme.onPrimaryContainer
                        : colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: AppSpacing.xxs),
                Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.labelSmall?.copyWith(
                    fontSize: 11,
                    fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                    color: selected
                        ? colorScheme.primary
                        : colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
