import 'package:app_ui/app_ui.dart';
import 'package:flutter_guide/l10n/app_localizations.dart';
import 'package:flutter_guide/src/features/home/widgets/component_groups/component_group/component_group_widget.dart';
import 'package:flutter_guide/src/features/home/widgets/component_groups/component_groups.dart';
import 'package:material_ui/material_ui.dart';

/// Section listing all component groups on the home screen.
class ComponentGroupsWidget extends StatelessWidget {
  /// Creates a [ComponentGroupsWidget].
  const ComponentGroupsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.only(
            left: AppSpacing.xl,
            bottom: AppSpacing.xs,
          ),
          child: Text(
            AppLocalizations.of(context).components,
            style: theme.textTheme.titleLarge,
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
          child: Column(
            children: List.generate(componentGroups.length, (index) {
              return ComponentGroupWidget(
                componentGroup: componentGroups[index],
              );
            }),
          ),
        ),
      ],
    );
  }
}
