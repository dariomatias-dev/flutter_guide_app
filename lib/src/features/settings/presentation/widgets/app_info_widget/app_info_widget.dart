import 'package:app_ui/app_ui.dart';
import 'package:flutter_guide/l10n/app_localizations.dart';
import 'package:flutter_guide/src/features/settings/presentation/providers/app_version_view_model_provider.dart';
import 'package:flutter_guide/src/features/settings/presentation/widgets/app_info_widget/source_code_button_widget.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Shows the app icon, name and version, plus a source code button.
class AppInfoWidget extends ConsumerWidget {
  /// Creates an [AppInfoWidget].
  const AppInfoWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final appVersion = ref.watch(appVersionViewModelProvider);
    final versionLabel =
        '${AppLocalizations.of(context).version} ${appVersion.value ?? '...'}';

    return Center(
      child: Column(
        children: <Widget>[
          Container(
            padding: const EdgeInsets.all(AppSpacing.lg),
            decoration: BoxDecoration(
              color: theme.colorScheme.primaryContainer,
              borderRadius: BorderRadius.circular(AppRadius.extraLarge),
            ),
            child: Image.asset(
              'assets/icons/flutter_guide_icon.png',
              width: 48,
              height: 48,
              excludeFromSemantics: true,
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          Text(
            'FlutterGuide',
            style: theme.textTheme.titleLarge,
          ),
          const SizedBox(height: AppSpacing.xxs),
          Text(
            versionLabel,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
          const SourceCodeButtonWidget(),
        ],
      ),
    );
  }
}
