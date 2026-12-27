import 'package:app_ui/src/tokens/app_spacing.dart';
import 'package:material_ui/material_ui.dart';

/// Content of a popup menu entry: an icon followed by its label.
class MenuItemLabelWidget extends StatelessWidget {
  /// Creates a [MenuItemLabelWidget].
  const MenuItemLabelWidget({
    required this.icon,
    required this.label,
    super.key,
  });

  /// Icon shown before the label.
  final IconData icon;

  /// Entry text.
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Icon(
          icon,
          size: 20,
          color: Theme.of(context).colorScheme.onSurfaceVariant,
        ),
        const SizedBox(width: AppSpacing.md),
        Flexible(child: Text(label)),
      ],
    );
  }
}
