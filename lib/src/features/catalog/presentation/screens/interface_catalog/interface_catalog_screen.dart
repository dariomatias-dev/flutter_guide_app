import 'dart:async';

import 'package:app_ui/app_ui.dart';
import 'package:flutter_guide/l10n/app_localizations.dart';
import 'package:flutter_guide/src/core/enums/interface_type_enum.dart';
import 'package:flutter_guide/src/core/navigation/navigators/catalog_navigator.dart';
import 'package:flutter_guide/src/features/catalog/data/models/interface_model.dart';
import 'package:flutter_guide/src/features/catalog/data/samples/sample_definitions/elements.dart';
import 'package:flutter_guide/src/features/catalog/data/samples/sample_definitions/uis.dart';
import 'package:flutter_guide/src/features/catalog/presentation/screens/component_sample/component_sample_args_resolver.dart';
import 'package:flutter_guide/src/features/catalog/presentation/widgets/infinity_scroll.dart';
import 'package:flutter_guide/src/shared/widgets/standard_app_bar_widget.dart';
import 'package:material_ui/material_ui.dart';

/// Lists reusable elements or full UI samples for a given interface type.
class InterfaceCatalogScreen extends StatelessWidget {
  /// Creates an [InterfaceCatalogScreen].
  const InterfaceCatalogScreen({
    required this.elementType,
    super.key,
  });

  /// Whether to show elements or UIs.
  final InterfaceTypeEnum elementType;

  @override
  Widget build(BuildContext context) {
    late final String title;
    late final String componentType;
    late final List<InterfaceModel> items;
    late final IconData icon;

    final appLocalizations = AppLocalizations.of(context);

    switch (elementType) {
      case InterfaceTypeEnum.element:
        title = appLocalizations.elements;
        componentType = 'elements';
        items = getElements(context);
        icon = Icons.extension_rounded;
      case InterfaceTypeEnum.ui:
        title = appLocalizations.uis;
        componentType = 'uis';
        items = getUis(context);
        icon = Icons.web_rounded;
    }

    return Scaffold(
      appBar: StandardAppBarWidget(
        titleName: title,
      ),
      body: InfinityScroll<InterfaceModel>(
        padding: const EdgeInsets.symmetric(
          vertical: AppSpacing.md,
        ),
        items: items,
        itemBuilder: (value) {
          return ListTileItemWidget(
            onTap: () {
              unawaited(
                ComponentSampleRoute(
                  $extra: ComponentSampleArgsResolver.resolve(
                    title: value.name,
                    folder: componentType,
                    fileName: value.fileName,
                    componentName: value.fileName,
                    sample: value.sample,
                  ),
                ).push(context),
              );
            },
            title: value.name,
            icon: value.icon ?? icon,
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
            trailingWidgets: <Widget>[
              Icon(
                Icons.keyboard_arrow_right_rounded,
                color: Theme.of(context).colorScheme.onSurfaceVariant,
                size: 20,
              ),
            ],
          );
        },
      ),
    );
  }
}
