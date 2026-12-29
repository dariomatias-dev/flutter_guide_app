import 'dart:async';

import 'package:app_ui/app_ui.dart';
import 'package:flutter_guide/l10n/app_localizations.dart';
import 'package:flutter_guide/src/core/enums/component_type_enum.dart';
import 'package:flutter_guide/src/core/enums/element_group_enum.dart';
import 'package:flutter_guide/src/core/navigation/navigators/catalog_navigator.dart';
import 'package:flutter_guide/src/features/catalog/data/models/interface_model.dart';
import 'package:flutter_guide/src/features/catalog/presentation/screens/component_sample/component_sample_args_resolver.dart';
import 'package:flutter_guide/src/features/catalog/presentation/screens/interface_catalog/widgets/ui_card_widget.dart';
import 'package:flutter_guide/src/shared/widgets/card_widget/save_button/save_button_widget.dart';
import 'package:material_ui/material_ui.dart';

/// Lists elements by group, or UIs as a gallery of miniatures.
class InterfaceCatalogListWidget extends StatelessWidget {
  /// Creates an [InterfaceCatalogListWidget].
  const InterfaceCatalogListWidget({
    required this.componentType,
    required this.items,
    super.key,
  });

  /// Either [ComponentType.elements] or [ComponentType.uis].
  final ComponentType componentType;

  /// Entries to list, all of [componentType].
  final List<InterfaceModel> items;

  void _open(BuildContext context, InterfaceModel item) {
    unawaited(
      ComponentSampleRoute(
        $extra: ComponentSampleArgsResolver.resolve(
          title: item.name,
          folder: componentType.name,
          fileName: item.fileName,
          componentName: item.fileName,
          sample: item.sample,
        ),
      ).push(context),
    );
  }

  @override
  Widget build(BuildContext context) => componentType == ComponentType.uis
      ? _buildGallery(context)
      : _buildGroups(context);

  Widget _buildGallery(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        const spacing = AppSpacing.md;
        final width = constraints.maxWidth - AppSpacing.lg * 2;
        final columns = (width / 240).ceil();
        final cardWidth = (width - spacing * (columns - 1)) / columns;

        return GridView.builder(
          padding: _padding(context),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columns,
            mainAxisSpacing: spacing,
            crossAxisSpacing: spacing,
            mainAxisExtent: UiCardWidget.heightFor(context, cardWidth),
          ),
          itemCount: items.length,
          itemBuilder: (context, index) => UiCardWidget(
            item: items[index],
            onTap: () => _open(context, items[index]),
          ),
        );
      },
    );
  }

  Widget _buildGroups(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context);

    return ListView(
      padding: _padding(context).copyWith(left: 0, right: 0),
      children: <Widget>[
        for (final (group, title) in <(ElementGroup, String)>[
          (ElementGroup.inputs, appLocalizations.groupInputs),
          (ElementGroup.loading, appLocalizations.groupLoading),
          (ElementGroup.feedback, appLocalizations.groupFeedback),
          (ElementGroup.lists, appLocalizations.groupLists),
          (ElementGroup.layout, appLocalizations.groupLayout),
        ])
          if (items.any((item) => item.group == group)) ...<Widget>[
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.xl,
                AppSpacing.md,
                AppSpacing.xl,
                AppSpacing.sm,
              ),
              child: Semantics(
                header: true,
                child: Text(
                  title,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
            ),
            for (final item in items)
              if (item.group == group)
                ListTileItemWidget(
                  onTap: () => _open(context, item),
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.xs,
                  ),
                  title: item.name,
                  subtitle: item.description,
                  icon: item.icon,
                  trailingWidgets: <Widget>[
                    SaveButtonWidget(
                      componentType: componentType,
                      componentName: item.fileName,
                    ),
                  ],
                ),
            const SizedBox(height: AppSpacing.sm),
          ],
      ],
    );
  }

  EdgeInsets _padding(BuildContext context) => EdgeInsets.fromLTRB(
    AppSpacing.lg,
    AppSpacing.md,
    AppSpacing.lg,
    AppSpacing.lg + MediaQuery.paddingOf(context).bottom,
  );
}
