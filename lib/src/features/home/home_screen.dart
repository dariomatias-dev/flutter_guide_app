import 'dart:async';

import 'package:app_ui/app_ui.dart';
import 'package:flutter_guide/l10n/app_localizations.dart';
import 'package:flutter_guide/src/core/di/floating_bar_clearance_provider.dart';
import 'package:flutter_guide/src/core/enums/interface_type_enum.dart';
import 'package:flutter_guide/src/core/navigation/navigators/catalog_navigator.dart';
import 'package:flutter_guide/src/features/home/widgets/border_list_tile_item_widget.dart';
import 'package:flutter_guide/src/features/home/widgets/component_groups/component_groups_widget.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Home tab: entry points to elements, UIs and component groups.
class HomeScreen extends ConsumerWidget {
  /// Creates a [HomeScreen].
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appLocalizations = AppLocalizations.of(context);
    final floatingBarClearance = ref.watch(floatingBarClearanceProvider);

    return ScrollConfiguration(
      behavior: ScrollConfiguration.of(context).copyWith(
        scrollbars: false,
      ),
      child: ListView(
        children: <Widget>[
          const SizedBox(height: AppSpacing.lg),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
            child: IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  Expanded(
                    child: BorderListTileItemWidget(
                      title: appLocalizations.elements,
                      description: appLocalizations.elementsDescription,
                      icon: Icons.extension_rounded,
                      emphasized: true,
                      onTap: () => unawaited(
                        CatalogRoute(
                          interfaceType: InterfaceTypeEnum.element.name,
                        ).push(context),
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: BorderListTileItemWidget(
                      title: appLocalizations.uis,
                      description: appLocalizations.uisDescription,
                      icon: Icons.web_rounded,
                      onTap: () => unawaited(
                        CatalogRoute(
                          interfaceType: InterfaceTypeEnum.ui.name,
                        ).push(context),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.xxxl),
          const ComponentGroupsWidget(),
          SizedBox(height: floatingBarClearance),
        ],
      ),
    );
  }
}
