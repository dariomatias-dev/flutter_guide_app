import 'package:app_ui/app_ui.dart';
import 'package:flutter_guide/l10n/app_localizations.dart';
import 'package:flutter_guide/src/features/catalog/presentation/screens/component_sample/component_sample_screen_inherited_widget.dart';
import 'package:flutter_guide/src/features/catalog/presentation/screens/component_sample/widgets/component_sample_app_bar/component_sample_app_bar_actions.dart';
import 'package:flutter_guide/src/features/catalog/presentation/screens/component_sample/widgets/component_sample_app_bar/component_sample_tab_bar_widget.dart';
import 'package:flutter_guide/src/shared/widgets/standard_app_bar_widget.dart';
import 'package:material_ui/material_ui.dart';

/// App bar for the component sample screen, with tabs and actions.
class ComponentSampleAppBarWidget extends StatelessWidget
    implements PreferredSizeWidget {
  /// Creates a [ComponentSampleAppBarWidget].
  const ComponentSampleAppBarWidget({
    required this.title,
    required this.popupMenuItems,
    required this.currentTabIndexNotifier,
    required this.tabController,
    super.key,
  });

  /// Title shown in the app bar.
  final String title;

  /// Optional extra popup menu entries.
  final List<PopupMenuEntry<dynamic>>? popupMenuItems;

  /// Currently selected tab index.
  final ValueNotifier<int> currentTabIndexNotifier;

  /// Controls the sample/code tab selection.
  final TabController tabController;

  @override
  Size get preferredSize => const Size.fromHeight(
    kToolbarHeight * 2,
  );

  @override
  Widget build(BuildContext context) {
    final inheritedWidget = ComponentSampleScreenInheritedWidget.of(context)!;
    final filePath = inheritedWidget.fileName;
    final componentName = inheritedWidget.componentName;

    return StandardAppBarWidget(
      titleName: title,
      actions: <Widget>[
        PopupMenuButton(
          icon: const Icon(Icons.more_vert_rounded),
          position: PopupMenuPosition.under,
          itemBuilder: (context) {
            return <PopupMenuEntry<dynamic>>[
              PopupMenuItem<void>(
                onTap: () => ComponentSampleAppBarActions.copyCode(
                  context,
                  filePath,
                ),
                child: MenuItemLabelWidget(
                  icon: Icons.copy_rounded,
                  label: AppLocalizations.of(context).copy,
                ),
              ),
              ...?popupMenuItems,
              PopupMenuItem<void>(
                onTap: () => ComponentSampleAppBarActions.shareComponent(
                  filePath,
                  componentName,
                ),
                child: MenuItemLabelWidget(
                  icon: Icons.share_rounded,
                  label: AppLocalizations.of(context).share,
                ),
              ),
            ];
          },
        ),
      ],
      bottom: ComponentSampleTabBarWidget(
        currentTabIndexNotifier: currentTabIndexNotifier,
        tabController: tabController,
      ),
    );
  }
}
