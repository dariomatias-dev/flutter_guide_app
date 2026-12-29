import 'package:app_ui/app_ui.dart';
import 'package:flutter_guide/l10n/app_localizations.dart';
import 'package:flutter_guide/src/core/enums/component_type_enum.dart';
import 'package:flutter_guide/src/features/catalog/presentation/providers/favorites_view_model_provider.dart';
import 'package:flutter_guide/src/shared/utils/snack_bar_utils.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Bookmark toggle button that saves or removes a component from favorites.
class SaveButtonWidget extends ConsumerWidget {
  /// Creates a [SaveButtonWidget].
  const SaveButtonWidget({
    required this.componentType,
    required this.componentName,
    super.key,
  });

  /// Category of the component being saved.
  final ComponentType componentType;

  /// Name of the component being saved.
  final String componentName;

  String _savedMessage(AppLocalizations l10n) {
    switch (componentType) {
      case ComponentType.function:
        return l10n.savedFunction;
      case ComponentType.package:
        return l10n.savedPackage;
      case ComponentType.widget:
      case ComponentType.material:
      case ComponentType.cupertino:
        return l10n.savedWidget;
      case ComponentType.elements:
        return l10n.savedElement;
      case ComponentType.uis:
        return l10n.savedUi;
    }
  }

  String _removedMessage(AppLocalizations l10n) {
    switch (componentType) {
      case ComponentType.function:
        return l10n.functionRemoved;
      case ComponentType.package:
        return l10n.packageRemoved;
      case ComponentType.widget:
      case ComponentType.material:
      case ComponentType.cupertino:
        return l10n.widgetRemoved;
      case ComponentType.elements:
        return l10n.elementRemoved;
      case ComponentType.uis:
        return l10n.uiRemoved;
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final saved = ref.watch(
      favoritesViewModelProvider.select(
        (state) => state[componentType]?.contains(componentName) ?? false,
      ),
    );

    final l10n = AppLocalizations.of(context);

    return IconButtonWidget(
      tooltip: saved ? l10n.remove : l10n.save,
      onTap: () {
        final isSaved = ref
            .read(favoritesViewModelProvider.notifier)
            .toggle(type: componentType, name: componentName);

        final l10n = AppLocalizations.of(context);

        SnackBarUtils.show(
          context,
          isSaved ? _savedMessage(l10n) : _removedMessage(l10n),
        );
      },
      child: Icon(
        saved ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
        color: saved
            ? Theme.of(context).colorScheme.primary
            : Theme.of(context).colorScheme.onSurfaceVariant,
        size: 24,
      ),
    );
  }
}
