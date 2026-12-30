import 'dart:async';

import 'package:app_ui/app_ui.dart';
import 'package:flutter_guide/l10n/app_localizations.dart';
import 'package:flutter_guide/src/core/constants/links/app_links.dart';
import 'package:flutter_guide/src/shared/utils/open_url/open_url.dart';
import 'package:material_ui/material_ui.dart';

/// Button that opens the app's source code repository.
class SourceCodeButtonWidget extends StatelessWidget {
  /// Creates a [SourceCodeButtonWidget].
  const SourceCodeButtonWidget({super.key});

  /// Corner radius of the button.
  BorderRadius get borderRadius => BorderRadius.circular(AppRadius.large);

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final overlay = colorScheme.onPrimaryContainer.withAlpha(20);

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
      ),
      child: InkWell(
        onTap: () {
          unawaited(
            openUrl(
              () => context,
              AppLinks.repository,
            ),
          );
        },
        borderRadius: borderRadius,
        overlayColor: WidgetStatePropertyAll(overlay),
        hoverColor: overlay,
        child: Ink(
          width: double.infinity,
          height: kMinInteractiveDimension,
          decoration: BoxDecoration(
            color: colorScheme.primaryContainer,
            borderRadius: borderRadius,
          ),
          child: Center(
            child: Text(
              AppLocalizations.of(context).sourceCode,
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: colorScheme.onPrimaryContainer,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
