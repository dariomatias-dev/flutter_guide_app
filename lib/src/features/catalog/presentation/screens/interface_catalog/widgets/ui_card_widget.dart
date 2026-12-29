import 'package:app_ui/app_ui.dart';
import 'package:flutter_guide/src/core/enums/component_type_enum.dart';
import 'package:flutter_guide/src/features/catalog/data/models/interface_model.dart';
import 'package:flutter_guide/src/shared/widgets/card_widget/save_button/save_button_widget.dart';
import 'package:material_ui/material_ui.dart';

/// Gallery card with a miniature of a UI sample above its name.
class UiCardWidget extends StatelessWidget {
  /// Creates a [UiCardWidget].
  const UiCardWidget({
    required this.item,
    required this.onTap,
    super.key,
  });

  /// The UI shown by the card.
  final InterfaceModel item;

  /// Called when the card is tapped.
  final VoidCallback onTap;

  static const _miniatureRatio = 1.5;

  /// Height of a card that is [width] wide, at the text scale of [context].
  static double heightFor(BuildContext context, double width) =>
      width * _miniatureRatio +
      AppSpacing.sm * 2 +
      MediaQuery.textScalerOf(context).scale(56);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Material(
      color: colorScheme.surface,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.large),
        side: BorderSide(color: colorScheme.outlineVariant),
      ),
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Expanded(
              child: ClipRect(child: _Miniature(child: item.sample)),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.md,
                AppSpacing.sm,
                AppSpacing.xs,
                AppSpacing.sm,
              ),
              child: SizedBox(
                height: MediaQuery.textScalerOf(context).scale(56),
                child: Row(
                  children: <Widget>[
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            item.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.labelLarge,
                          ),
                          Flexible(
                            child: Text(
                              item.description,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: colorScheme.onSurfaceVariant,
                                height: 1.2,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SaveButtonWidget(
                      componentType: ComponentType.uis,
                      componentName: item.fileName,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// The real [child] laid out at the size of a phone and scaled down.
///
/// It is a picture of the screen, so everything that could reach the user or
/// the route is off: touch, focus, animations, heroes, semantics and the
/// scroll controller of the route.
class _Miniature extends StatelessWidget {
  const _Miniature({required this.child});

  final Widget child;

  static const _screenSize = Size(390, 390 * UiCardWidget._miniatureRatio);

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return ExcludeSemantics(
      child: IgnorePointer(
        child: ExcludeFocus(
          child: TickerMode(
            enabled: false,
            child: HeroMode(
              enabled: false,
              child: PrimaryScrollController.none(
                child: RepaintBoundary(
                  child: FittedBox(
                    fit: BoxFit.cover,
                    alignment: Alignment.topCenter,
                    clipBehavior: Clip.hardEdge,
                    child: SizedBox.fromSize(
                      size: _screenSize,
                      child: MediaQuery(
                        data: MediaQueryData(
                          size: _screenSize,
                          devicePixelRatio: MediaQuery.devicePixelRatioOf(
                            context,
                          ),
                        ),
                        child: Theme(
                          data: isDark ? ThemeData.dark() : ThemeData.light(),
                          child: child,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
