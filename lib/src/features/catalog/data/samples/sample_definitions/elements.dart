import 'package:flutter_guide/l10n/app_localizations.dart';
import 'package:flutter_guide/src/core/enums/component_type_enum.dart';
import 'package:flutter_guide/src/core/enums/element_group_enum.dart';
import 'package:flutter_guide/src/core/models/component_infos_model.dart';
import 'package:flutter_guide/src/core/models/component_summary_model.dart';
import 'package:flutter_guide/src/features/catalog/data/models/interface_model.dart';
import 'package:flutter_guide/src/features/catalog/data/samples/sample_components/elements/custom_popup_menu_sample.dart';
import 'package:flutter_guide/src/features/catalog/data/samples/sample_components/elements/gaps_sample.dart';
import 'package:flutter_guide/src/features/catalog/data/samples/sample_components/elements/image_loader_sample.dart';
import 'package:flutter_guide/src/features/catalog/data/samples/sample_components/elements/infinite_grid_view_sample.dart';
import 'package:flutter_guide/src/features/catalog/data/samples/sample_components/elements/loading_button_sample.dart';
import 'package:flutter_guide/src/features/catalog/data/samples/sample_components/elements/loading_dialog_sample.dart';
import 'package:flutter_guide/src/features/catalog/data/samples/sample_components/elements/loading_screen_sample.dart';
import 'package:flutter_guide/src/features/catalog/data/samples/sample_components/elements/pagination_sample.dart';
import 'package:flutter_guide/src/features/catalog/data/samples/sample_components/elements/password_field_sample.dart';
import 'package:material_ui/material_ui.dart';

/// Returns the element samples, localized via [context].
List<InterfaceModel> getElements(
  BuildContext context,
) {
  final appLocalizations = AppLocalizations.of(context);

  return <InterfaceModel>[
    InterfaceModel(
      name: appLocalizations.customPopupMenu,
      description: appLocalizations.customPopupMenuDescription,
      type: ComponentType.elements,
      group: ElementGroup.layout,
      fileName: 'custom_popup_menu',
      icon: Icons.menu_open_rounded,
      sample: const CustomPopupMenuSample(),
    ),
    InterfaceModel(
      name: appLocalizations.gaps,
      description: appLocalizations.gapsDescription,
      type: ComponentType.elements,
      group: ElementGroup.layout,
      fileName: 'gaps',
      icon: Icons.height_rounded,
      sample: const GapsSample(),
    ),
    InterfaceModel(
      name: appLocalizations.imageLoader,
      description: appLocalizations.imageLoaderDescription,
      type: ComponentType.elements,
      group: ElementGroup.loading,
      fileName: 'image_loader',
      icon: Icons.image_rounded,
      sample: const ImageLoaderSample(),
    ),
    InterfaceModel(
      name: appLocalizations.infiniteGridView,
      description: appLocalizations.infiniteGridViewDescription,
      type: ComponentType.elements,
      group: ElementGroup.lists,
      fileName: 'infinite_grid_view',
      icon: Icons.grid_view_rounded,
      sample: const InfiniteGridViewSample(),
    ),
    InterfaceModel(
      name: appLocalizations.loadingButton,
      description: appLocalizations.loadingButtonDescription,
      type: ComponentType.elements,
      group: ElementGroup.loading,
      fileName: 'loading_button',
      icon: Icons.smart_button_rounded,
      sample: const LoadingButtonSample(),
    ),
    InterfaceModel(
      name: appLocalizations.loadingDialog,
      description: appLocalizations.loadingDialogDescription,
      type: ComponentType.elements,
      group: ElementGroup.loading,
      fileName: 'loading_dialog',
      icon: Icons.pending_rounded,
      sample: const LoadingDialogSample(),
    ),
    InterfaceModel(
      name: appLocalizations.loadingScreen,
      description: appLocalizations.loadingScreenDescription,
      type: ComponentType.elements,
      group: ElementGroup.loading,
      fileName: 'loading_screen',
      icon: Icons.hourglass_top_rounded,
      sample: const LoadingScreenSample(),
    ),
    InterfaceModel(
      name: appLocalizations.pagination,
      description: appLocalizations.paginationDescription,
      type: ComponentType.elements,
      group: ElementGroup.lists,
      fileName: 'pagination',
      icon: Icons.auto_stories_rounded,
      sample: const PaginationSample(),
    ),
    InterfaceModel(
      name: appLocalizations.passwordField,
      description: appLocalizations.passwordFieldDescription,
      type: ComponentType.elements,
      group: ElementGroup.inputs,
      fileName: 'password_field',
      icon: Icons.password_rounded,
      sample: const PasswordFieldSample(),
    ),
  ];
}

/// Returns element component infos, localized via [context].
ComponentInfosModel getElementInfos(BuildContext context) {
  final elements = getElements(context);

  final elementNames = <String>[];
  final samples = <String, ComponentSummaryModel>{};

  for (final element in elements) {
    elementNames.add(element.fileName);

    samples[element.fileName] = ComponentSummaryModel(
      name: element.name,
      type: ComponentType.elements,
      sample: element.sample,
      fileName: element.fileName,
    );
  }

  return ComponentInfosModel(
    componentNames: elementNames,
    samples: samples,
  );
}
