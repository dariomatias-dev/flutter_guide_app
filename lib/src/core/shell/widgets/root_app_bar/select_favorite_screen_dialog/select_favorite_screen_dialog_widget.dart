import 'dart:async';

import 'package:app_ui/app_ui.dart';
import 'package:flutter_guide/l10n/app_localizations.dart';
import 'package:flutter_guide/src/core/enums/component_type_enum.dart';
import 'package:flutter_guide/src/core/navigation/navigators/catalog_navigator.dart';
import 'package:material_ui/material_ui.dart';

/// Dialog letting the user pick which favorites list to open.
class SelectFavoriteScreenDialogWidget extends StatelessWidget {
  /// Creates a [SelectFavoriteScreenDialogWidget].
  const SelectFavoriteScreenDialogWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context);

    return DialogWidget(
      title: appLocalizations.favorites,
      actions: <DialogButtonWidget>[
        DialogButtonWidget(
          onTap: () {
            Navigator.pop(context);
          },
          text: appLocalizations.ok,
        ),
      ],
      children: <Widget>[
        for (final (type, title, icon) in <(ComponentType, String, IconData)>[
          (
            ComponentType.widget,
            appLocalizations.widgets,
            Icons.widgets_rounded,
          ),
          (
            ComponentType.function,
            appLocalizations.functions,
            Icons.functions_rounded,
          ),
          (
            ComponentType.package,
            appLocalizations.packages,
            Icons.archive_rounded,
          ),
          (
            ComponentType.elements,
            appLocalizations.elements,
            Icons.extension_rounded,
          ),
          (ComponentType.uis, appLocalizations.uis, Icons.web_rounded),
        ])
          ListTileItemWidget(
            onTap: () {
              Navigator.pop(context);

              unawaited(SavedComponentsRoute(type: type.name).push(context));
            },
            title: title,
            icon: icon,
          ),
      ],
    );
  }
}
