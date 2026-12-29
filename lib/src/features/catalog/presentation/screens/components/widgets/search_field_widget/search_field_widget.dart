import 'package:app_ui/app_ui.dart';
import 'package:flutter_guide/l10n/app_localizations.dart';
import 'package:flutter_guide/src/core/enums/component_type_enum.dart';
import 'package:material_ui/material_ui.dart';

/// Search field shown above component lists, with a clear button.
class SearchFieldWidget extends StatefulWidget {
  /// Creates a [SearchFieldWidget].
  const SearchFieldWidget({
    required this.componentType,
    required this.onChange,
    required this.searchClear,
    super.key,
  });

  /// Category being searched, used for the hint text.
  final ComponentType componentType;

  /// Called with the query whenever it changes.
  final void Function(
    String value,
  )
  onChange;

  /// Called when the search is cleared.
  final VoidCallback searchClear;

  @override
  State<SearchFieldWidget> createState() => _SearchFieldWidgetState();
}

class _SearchFieldWidgetState extends State<SearchFieldWidget> {
  final _searchFieldController = TextEditingController();

  void _searchFieldClear() {
    widget.searchClear();
    _searchFieldController.clear();
  }

  @override
  void dispose() {
    _searchFieldController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context);

    late final String hintText;
    switch (widget.componentType) {
      case ComponentType.widget:
        hintText = appLocalizations.widget;
      case ComponentType.function:
        hintText = appLocalizations.function;
      case ComponentType.material:
      case ComponentType.cupertino:
      case ComponentType.package:
        hintText = appLocalizations.package;
      case ComponentType.elements:
        hintText = appLocalizations.element;
      case ComponentType.uis:
        hintText = appLocalizations.ui;
    }

    return Container(
      width: double.infinity,
      height: 48,
      margin: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
      ),
      child: TextFormField(
        controller: _searchFieldController,
        decoration: InputDecoration(
          prefixIcon: const Icon(
            Icons.search_rounded,
            size: 20,
          ),
          suffixIcon: ValueListenableBuilder<TextEditingValue>(
            valueListenable: _searchFieldController,
            builder: (context, value, child) {
              if (value.text.isEmpty) {
                return const SizedBox.shrink();
              }

              return IconButton(
                onPressed: _searchFieldClear,
                tooltip: appLocalizations.clearSearch,
                icon: const Icon(Icons.close_rounded, size: 20),
              );
            },
          ),
          hintText: '$hintText...',
        ),
        onChanged: widget.onChange,
        onTapOutside: (event) {
          FocusManager.instance.primaryFocus?.unfocus();
        },
      ),
    );
  }
}
