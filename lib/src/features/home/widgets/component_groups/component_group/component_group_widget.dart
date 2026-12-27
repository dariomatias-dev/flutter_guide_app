import 'dart:async';

import 'package:app_ui/app_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_guide/l10n/app_localizations.dart';
import 'package:flutter_guide/src/core/enums/component_type_enum.dart';
import 'package:flutter_guide/src/features/catalog/data/providers/components_repository_provider.dart';
import 'package:flutter_guide/src/features/home/widgets/component_groups/component_group_model.dart';
import 'package:flutter_guide/src/shared/widgets/banner_ad_widget.dart';
import 'package:flutter_guide/src/shared/widgets/card_widget/card_widget.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

const _adInterval = 5;

/// Expandable group listing its components, with interleaved ads.
class ComponentGroupWidget extends ConsumerStatefulWidget {
  /// Creates a [ComponentGroupWidget].
  const ComponentGroupWidget({
    required this.componentGroup,
    super.key,
  });

  /// The group of components to display.
  final ComponentGroupModel componentGroup;

  @override
  ConsumerState<ComponentGroupWidget> createState() =>
      _ComponentGroupWidgetState();
}

class _ComponentGroupWidgetState extends ConsumerState<ComponentGroupWidget>
    with SingleTickerProviderStateMixin {
  late final AnimationController _animationController;
  late final Animation<double> _animation;

  bool _isExpanded = false;

  @override
  void initState() {
    _animationController = AnimationController(
      duration:
          AppDurations.base *
          (widget.componentGroup.components.length / 10).ceil(),
      vsync: this,
    );
    _animation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.fastOutSlowIn,
    );

    super.initState();
  }

  void _handleTap() {
    setState(() {
      _isExpanded = !_isExpanded;
    });

    if (_isExpanded) {
      unawaited(_animationController.forward());
    } else {
      unawaited(_animationController.reverse());
    }
  }

  @override
  void dispose() {
    _animationController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final components = widget.componentGroup.components;

    final itemCount = components.length;
    final adCount = (itemCount / _adInterval).floor();
    final totalItems = itemCount + adCount;

    final componentsRepository = ref.watch(componentsRepositoryProvider);

    return Column(
      children: <Widget>[
        ListTileItemWidget(
          onTap: _handleTap,
          title: widget.componentGroup.title(AppLocalizations.of(context)),
          icon: widget.componentGroup.icon,
          trailingWidgets: <Widget>[
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.sm,
                vertical: AppSpacing.xxs,
              ),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(AppRadius.full),
              ),
              child: Text(
                '${widget.componentGroup.components.length}',
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.xs),
            Icon(
              _isExpanded
                  ? Icons.keyboard_arrow_down_rounded
                  : Icons.keyboard_arrow_right_rounded,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
              size: 20,
            ),
          ],
        ),
        SizeTransition(
          sizeFactor: _animation,
          alignment: Alignment.topCenter,
          child: Column(
            children: List.generate(totalItems, (index) {
              if ((index + 1) % (_adInterval + 1) == 0) {
                return const BannerAdWidget();
              }

              final componentIndex = index - (index ~/ (_adInterval + 1));
              final componentName = components[componentIndex];
              final component = componentsRepository.getComponentByName(
                type: ComponentType.widget,
                name: componentName,
              );

              return CardWidget(
                icon: component.icon ?? Icons.layers_rounded,
                componentName: component.name,
                componentType: ComponentType.widget,
                videoId: component.videoId,
                padding: const EdgeInsets.only(
                  left: AppSpacing.xl,
                ),
              );
            }),
          ),
        ),
      ],
    );
  }
}
