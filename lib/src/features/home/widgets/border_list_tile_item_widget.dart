import 'package:app_ui/app_ui.dart';
import 'package:material_ui/material_ui.dart';

/// A filled home entry tile: icon, title and a short description.
///
/// [emphasized] paints it in the solid brand color; otherwise it takes the
/// softer container tone, so two tiles side by side read as a pair with one
/// lead instead of two equal blocks.
class BorderListTileItemWidget extends StatelessWidget {
  /// Creates a [BorderListTileItemWidget].
  const BorderListTileItemWidget({
    required this.title,
    required this.description,
    required this.icon,
    required this.onTap,
    super.key,
    this.emphasized = false,
  });

  /// Tile title.
  final String title;

  /// One-line summary under the title.
  final String description;

  /// Leading icon.
  final IconData icon;

  /// Called when the tile is tapped.
  final VoidCallback onTap;

  /// Whether the tile uses the solid brand color.
  final bool emphasized;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final background = emphasized
        ? colorScheme.primary
        : colorScheme.primaryContainer;
    final foreground = emphasized
        ? colorScheme.onPrimary
        : colorScheme.onPrimaryContainer;
    final borderRadius = BorderRadius.circular(AppRadius.extraLarge);

    return Material(
      color: background,
      borderRadius: borderRadius,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        splashColor: foreground.withAlpha(30),
        highlightColor: foreground.withAlpha(15),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                children: <Widget>[
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: foreground.withAlpha(36),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(icon, color: foreground, size: 20),
                  ),
                  const Spacer(),
                  Icon(
                    Icons.arrow_forward_rounded,
                    color: foreground.withAlpha(200),
                    size: 20,
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.xxl),
              Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.titleLarge?.copyWith(color: foreground),
              ),
              const SizedBox(height: AppSpacing.xxs),
              Text(
                description,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: foreground.withAlpha(200),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
