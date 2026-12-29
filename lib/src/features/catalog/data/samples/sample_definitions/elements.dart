import 'package:flutter_guide/l10n/app_localizations.dart';
import 'package:flutter_guide/src/core/enums/component_type_enum.dart';
import 'package:flutter_guide/src/core/enums/element_group_enum.dart';
import 'package:flutter_guide/src/core/models/component_infos_model.dart';
import 'package:flutter_guide/src/core/models/component_summary_model.dart';
import 'package:flutter_guide/src/features/catalog/data/models/interface_model.dart';
import 'package:flutter_guide/src/features/catalog/data/samples/sample_components/elements/bar_chart_sample.dart';
import 'package:flutter_guide/src/features/catalog/data/samples/sample_components/elements/custom_dropdown_sample.dart';
import 'package:flutter_guide/src/features/catalog/data/samples/sample_components/elements/custom_popup_menu_sample.dart';
import 'package:flutter_guide/src/features/catalog/data/samples/sample_components/elements/empty_state_sample.dart';
import 'package:flutter_guide/src/features/catalog/data/samples/sample_components/elements/error_state_sample.dart';
import 'package:flutter_guide/src/features/catalog/data/samples/sample_components/elements/filter_bottom_sheet_sample.dart';
import 'package:flutter_guide/src/features/catalog/data/samples/sample_components/elements/gaps_sample.dart';
import 'package:flutter_guide/src/features/catalog/data/samples/sample_components/elements/image_loader_sample.dart';
import 'package:flutter_guide/src/features/catalog/data/samples/sample_components/elements/infinite_grid_view_sample.dart';
import 'package:flutter_guide/src/features/catalog/data/samples/sample_components/elements/loading_button_sample.dart';
import 'package:flutter_guide/src/features/catalog/data/samples/sample_components/elements/loading_dialog_sample.dart';
import 'package:flutter_guide/src/features/catalog/data/samples/sample_components/elements/loading_screen_sample.dart';
import 'package:flutter_guide/src/features/catalog/data/samples/sample_components/elements/pagination_sample.dart';
import 'package:flutter_guide/src/features/catalog/data/samples/sample_components/elements/password_field_sample.dart';
import 'package:flutter_guide/src/features/catalog/data/samples/sample_components/elements/quantity_stepper_sample.dart';
import 'package:flutter_guide/src/features/catalog/data/samples/sample_components/elements/search_suggestions_sample.dart';
import 'package:flutter_guide/src/features/catalog/data/samples/sample_components/elements/skeleton_loader_sample.dart';
import 'package:flutter_guide/src/features/catalog/data/samples/sample_components/elements/star_rating_sample.dart';
import 'package:material_ui/material_ui.dart';

/// Returns the element samples, localized via [context].
List<InterfaceModel> getElements(
  BuildContext context,
) {
  final appLocalizations = AppLocalizations.of(context);

  return <InterfaceModel>[
    InterfaceModel(
      name: appLocalizations.customDropdown,
      description: appLocalizations.customDropdownDescription,
      type: ComponentType.elements,
      group: ElementGroup.inputs,
      fileName: 'custom_dropdown',
      icon: Icons.expand_circle_down_rounded,
      sample: const CustomDropdownSample(),
    ),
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
      name: appLocalizations.emptyState,
      description: appLocalizations.emptyStateDescription,
      type: ComponentType.elements,
      group: ElementGroup.feedback,
      fileName: 'empty_state',
      icon: Icons.inbox_rounded,
      sample: const EmptyStateSample(),
    ),
    InterfaceModel(
      name: appLocalizations.errorState,
      description: appLocalizations.errorStateDescription,
      type: ComponentType.elements,
      group: ElementGroup.feedback,
      fileName: 'error_state',
      icon: Icons.cloud_off_rounded,
      sample: const ErrorStateSample(),
    ),
    InterfaceModel(
      name: appLocalizations.filterBottomSheet,
      description: appLocalizations.filterBottomSheetDescription,
      type: ComponentType.elements,
      group: ElementGroup.layout,
      fileName: 'filter_bottom_sheet',
      icon: Icons.tune_rounded,
      sample: const FilterBottomSheetSample(),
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
    InterfaceModel(
      name: appLocalizations.quantityStepper,
      description: appLocalizations.quantityStepperDescription,
      type: ComponentType.elements,
      group: ElementGroup.inputs,
      fileName: 'quantity_stepper',
      icon: Icons.exposure_rounded,
      sample: const QuantityStepperSample(),
    ),
    InterfaceModel(
      name: appLocalizations.searchSuggestions,
      description: appLocalizations.searchSuggestionsDescription,
      type: ComponentType.elements,
      group: ElementGroup.inputs,
      fileName: 'search_suggestions',
      icon: Icons.manage_search_rounded,
      sample: const SearchSuggestionsSample(),
    ),
    InterfaceModel(
      name: appLocalizations.barChart,
      description: appLocalizations.barChartDescription,
      type: ComponentType.elements,
      group: ElementGroup.lists,
      fileName: 'bar_chart',
      icon: Icons.bar_chart_rounded,
      sample: const BarChartSample(),
    ),
    InterfaceModel(
      name: appLocalizations.skeletonLoader,
      description: appLocalizations.skeletonLoaderDescription,
      type: ComponentType.elements,
      group: ElementGroup.loading,
      fileName: 'skeleton_loader',
      icon: Icons.view_agenda_rounded,
      sample: const SkeletonLoaderSample(),
    ),
    InterfaceModel(
      name: appLocalizations.starRating,
      description: appLocalizations.starRatingDescription,
      type: ComponentType.elements,
      group: ElementGroup.inputs,
      fileName: 'star_rating',
      icon: Icons.star_half_rounded,
      sample: const StarRatingSample(),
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
