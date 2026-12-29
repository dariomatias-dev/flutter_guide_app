import 'package:app_ui/src/tokens/app_radius.dart';
import 'package:app_ui/src/tokens/app_spacing.dart';
import 'package:app_ui/src/widgets/ink_well_button_widget.dart';
import 'package:material_ui/material_ui.dart';

/// Side of the tinted square behind the leading icon.
const _iconBadgeSize = 32.0;

/// A tappable list row with an optional icon, title and trailing widgets.
class ListTileItemWidget extends StatelessWidget {
  /// Creates a [ListTileItemWidget].
  const ListTileItemWidget({
    required this.title,
    super.key,
    this.subtitle,
    this.onTap,
    this.icon,
    this.openInBrowser = false,
    this.borderRadius = 0.0,
    this.padding,
    this.trailingWidgets,
  });

  /// Called when the row is tapped.
  final VoidCallback? onTap;

  /// Text shown in the row.
  final String title;

  /// Optional second line, below the title.
  final String? subtitle;

  /// Optional leading icon.
  final IconData? icon;

  /// Whether to show an "open in browser" indicator.
  final bool openInBrowser;

  /// Corner radius of the row's ink effect.
  final double borderRadius;

  /// Optional outer padding.
  final EdgeInsets? padding;

  /// Optional widgets shown at the end of the row.
  final List<Widget>? trailingWidgets;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final enabled = onTap != null;

    return InkWellButtonWidget(
      onTap: onTap,
      borderRadius: borderRadius,
      child: Padding(
        padding: padding ?? EdgeInsets.zero,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
          ),
          child: Row(
            children: <Widget>[
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: AppSpacing.smMd,
                  ),
                  child: Row(
                    children: <Widget>[
                      if (icon != null) ...<Widget>[
                        Container(
                          width: _iconBadgeSize,
                          height: _iconBadgeSize,
                          decoration: BoxDecoration(
                            color: colorScheme.primaryContainer.withAlpha(
                              enabled ? 255 : 128,
                            ),
                            borderRadius: BorderRadius.circular(
                              AppRadius.extraSmall,
                            ),
                          ),
                          child: Icon(
                            icon,
                            color: colorScheme.onPrimaryContainer.withAlpha(
                              enabled ? 255 : 128,
                            ),
                            size: 18,
                          ),
                        ),
                        const SizedBox(width: AppSpacing.md),
                      ],
                      Flexible(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              title,
                              overflow: TextOverflow.ellipsis,
                              style: Theme.of(context).textTheme.bodyMedium
                                  ?.copyWith(
                                    fontWeight: FontWeight.w500,
                                    color: colorScheme.onSurface.withAlpha(
                                      enabled ? 255 : 153,
                                    ),
                                  ),
                            ),
                            if (subtitle != null)
                              Text(
                                subtitle!,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: Theme.of(context).textTheme.bodySmall
                                    ?.copyWith(
                                      color: colorScheme.onSurfaceVariant,
                                    ),
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Row(
                children: <Widget>[
                  if (openInBrowser)
                    Icon(
                      Icons.open_in_new_rounded,
                      color: colorScheme.onSurfaceVariant.withAlpha(
                        enabled ? 255 : 128,
                      ),
                      size: 18,
                    ),
                  ...?trailingWidgets,
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
