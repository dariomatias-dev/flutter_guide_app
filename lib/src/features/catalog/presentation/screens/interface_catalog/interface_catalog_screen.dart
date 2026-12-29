import 'package:app_ui/app_ui.dart';
import 'package:flutter_guide/l10n/app_localizations.dart';
import 'package:flutter_guide/src/core/enums/component_type_enum.dart';
import 'package:flutter_guide/src/core/enums/interface_type_enum.dart';
import 'package:flutter_guide/src/features/catalog/data/samples/sample_definitions/elements.dart';
import 'package:flutter_guide/src/features/catalog/data/samples/sample_definitions/uis.dart';
import 'package:flutter_guide/src/features/catalog/presentation/screens/components/widgets/search_field_widget/search_field_widget.dart';
import 'package:flutter_guide/src/features/catalog/presentation/screens/interface_catalog/widgets/interface_catalog_list_widget.dart';
import 'package:flutter_guide/src/shared/widgets/standard_app_bar_widget.dart';
import 'package:material_ui/material_ui.dart';

/// Screen listing the element or UI samples for a given type.
class InterfaceCatalogScreen extends StatefulWidget {
  /// Creates an [InterfaceCatalogScreen].
  const InterfaceCatalogScreen({
    required this.elementType,
    super.key,
  });

  /// Whether to list elements or full UIs.
  final InterfaceTypeEnum elementType;

  @override
  State<InterfaceCatalogScreen> createState() => _InterfaceCatalogScreenState();
}

class _InterfaceCatalogScreenState extends State<InterfaceCatalogScreen> {
  String _query = '';

  bool _matches(String text) =>
      text.toLowerCase().contains(_query.trim().toLowerCase());

  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context);
    final (title, componentType, entries) = switch (widget.elementType) {
      InterfaceTypeEnum.element => (
        appLocalizations.elements,
        ComponentType.elements,
        getElements(context),
      ),
      InterfaceTypeEnum.ui => (
        appLocalizations.uis,
        ComponentType.uis,
        getUis(context),
      ),
    };
    final items = entries
        .where((item) => _matches(item.name) || _matches(item.description))
        .toList();

    return Scaffold(
      appBar: StandardAppBarWidget(
        titleName: title,
      ),
      body: Column(
        children: <Widget>[
          const SizedBox(height: AppSpacing.sm),
          SearchFieldWidget(
            componentType: componentType,
            onChange: (value) => setState(() => _query = value),
            searchClear: () => setState(() => _query = ''),
          ),
          Expanded(
            child: items.isEmpty
                ? Center(child: Text(appLocalizations.noResults))
                : InterfaceCatalogListWidget(
                    componentType: componentType,
                    items: items,
                  ),
          ),
        ],
      ),
    );
  }
}
