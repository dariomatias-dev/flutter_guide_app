import 'package:flutter_guide/l10n/app_localizations.dart';
import 'package:flutter_guide/src/core/enums/component_type_enum.dart';
import 'package:flutter_guide/src/features/catalog/data/models/interface_model.dart';
import 'package:flutter_guide/src/features/catalog/data/providers/components_repository_provider.dart';
import 'package:flutter_guide/src/features/catalog/data/samples/sample_definitions/elements.dart';
import 'package:flutter_guide/src/features/catalog/data/samples/sample_definitions/uis.dart';
import 'package:flutter_guide/src/features/catalog/presentation/providers/favorites_view_model_provider.dart';
import 'package:flutter_guide/src/features/catalog/presentation/screens/components/components_screen.dart';
import 'package:flutter_guide/src/features/catalog/presentation/screens/interface_catalog/widgets/interface_catalog_list_widget.dart';
import 'package:flutter_guide/src/shared/widgets/standard_app_bar_widget.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Screen listing the user's saved components of a given type.
class SavedComponentsScreen extends ConsumerWidget {
  /// Creates a [SavedComponentsScreen].
  const SavedComponentsScreen({
    required this.componentType,
    super.key,
  });

  /// Category of saved components to show.
  final ComponentType componentType;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appLocalizations = AppLocalizations.of(context);

    late final String titleScreen;
    late final String missingElementsMessage;
    switch (componentType) {
      case ComponentType.widget:
        titleScreen = appLocalizations.savedWidgets;
        missingElementsMessage = appLocalizations.noWidgetSaved;
      case ComponentType.function:
        titleScreen = appLocalizations.savedFunctions;
        missingElementsMessage = appLocalizations.noFunctionSaved;
      case ComponentType.material:
      case ComponentType.cupertino:
      case ComponentType.package:
        titleScreen = appLocalizations.savedPackages;
        missingElementsMessage = appLocalizations.noPackageSaved;
      case ComponentType.elements:
        titleScreen = appLocalizations.savedElements;
        missingElementsMessage = appLocalizations.noElementSaved;
      case ComponentType.uis:
        titleScreen = appLocalizations.savedUis;
        missingElementsMessage = appLocalizations.noUiSaved;
    }

    final savedNames = ref.watch(
      favoritesViewModelProvider.select(
        (state) => state[componentType] ?? const <String>{},
      ),
    );

    final list = switch (componentType) {
      ComponentType.elements => _buildInterfaces(
        getElements(context),
        savedNames,
      ),
      ComponentType.uis => _buildInterfaces(getUis(context), savedNames),
      _ => _buildComponents(ref, savedNames),
    };

    return Scaffold(
      appBar: StandardAppBarWidget(
        titleName: titleScreen,
      ),
      body:
          list ??
          Center(
            child: Text(missingElementsMessage),
          ),
    );
  }

  Widget? _buildInterfaces(List<InterfaceModel> all, Set<String> savedNames) {
    final items = all
        .where((item) => savedNames.contains(item.fileName))
        .toList();

    return items.isEmpty
        ? null
        : InterfaceCatalogListWidget(
            componentType: componentType,
            items: items,
          );
  }

  Widget? _buildComponents(WidgetRef ref, Set<String> savedNames) {
    final components = ref
        .watch(componentsRepositoryProvider)
        .getComponentsByType(componentType)
        .where((component) => savedNames.contains(component.name))
        .toList();

    return components.isEmpty
        ? null
        : ComponentsScreen(
            key: ValueKey(componentType),
            componentType: componentType,
            components: components,
          );
  }
}
