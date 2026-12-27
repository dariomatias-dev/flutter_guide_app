import 'package:flutter_guide/l10n/app_localizations.dart';
import 'package:flutter_guide/src/core/constants/links/app_links.dart';
import 'package:flutter_guide/src/features/settings/domain/entities/doc_and_resources_model.dart';
import 'package:material_ui/material_ui.dart';

/// Returns the documentation and resource links shown in settings.
List<DocAndResourcesModel> getDocsAndResources(BuildContext context) {
  final appLocalizations = AppLocalizations.of(context);

  return <DocAndResourcesModel>[
    DocAndResourcesModel(
      name: appLocalizations.flutterDocs,
      icon: Icons.menu_book_rounded,
      url: AppLinks.flutterDocs,
    ),
    DocAndResourcesModel(
      name: appLocalizations.dartDocs,
      icon: Icons.code_rounded,
      url: AppLinks.dartDocs,
    ),
    const DocAndResourcesModel(
      name: 'Dart Pad',
      icon: Icons.terminal_rounded,
      url: AppLinks.dartPad,
    ),
    DocAndResourcesModel(
      name: 'pub.dev - ${appLocalizations.packages}',
      icon: Icons.inventory_2_rounded,
      url: AppLinks.pubDev,
    ),
    DocAndResourcesModel(
      name: appLocalizations.samples,
      icon: Icons.collections_bookmark_rounded,
      url: AppLinks.flutterSamples,
    ),
  ];
}
