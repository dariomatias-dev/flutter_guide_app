import 'dart:async';

import 'package:app_ui/app_ui.dart';
import 'package:flutter_guide/l10n/app_localizations.dart';
import 'package:flutter_guide/l10n/l10n.dart';
import 'package:flutter_guide/src/core/constants/links/app_links.dart';
import 'package:flutter_guide/src/core/di/floating_bar_clearance_provider.dart';
import 'package:flutter_guide/src/core/navigation/navigators/code_theme_navigator.dart';
import 'package:flutter_guide/src/features/settings/presentation/widgets/about_dialog_widget.dart';
import 'package:flutter_guide/src/features/settings/presentation/widgets/app_info_widget/app_info_widget.dart';
import 'package:flutter_guide/src/features/settings/presentation/widgets/docs_and_resources_dialog_widget.dart';
import 'package:flutter_guide/src/features/settings/presentation/widgets/select_language_widget.dart';
import 'package:flutter_guide/src/shared/utils/open_url/open_url.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Settings tab with app info, language, links and about dialogs.
class SettingsScreen extends ConsumerWidget {
  /// Creates a [SettingsScreen].
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appLocalizations = AppLocalizations.of(context);
    final floatingBarClearance = ref.watch(floatingBarClearanceProvider);

    return ScrollConfiguration(
      behavior: ScrollConfiguration.of(context).copyWith(
        scrollbars: false,
      ),
      child: SingleChildScrollView(
        child: Column(
          children: <Widget>[
            const SizedBox(height: AppSpacing.xxl),
            const AppInfoWidget(),
            const SizedBox(height: AppSpacing.xxl),
            SectionCardWidget(
              children: <Widget>[
                SelectLanguageWidget(
                  title: appLocalizations.language,
                ),
                ListTileItemWidget(
                  title: appLocalizations.codeTheme,
                  icon: Icons.palette_rounded,
                  onTap: () => unawaited(const CodeThemeRoute().push(context)),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            SectionCardWidget(
              children: <Widget>[
                ListTileItemWidget(
                  title: appLocalizations.docsAndResources,
                  icon: Icons.menu_book_rounded,
                  onTap: () => showDialog<void>(
                    context: context,
                    builder: (context) => const DocsAndResourcesDialogWidget(),
                  ),
                ),
                ListTileItemWidget(
                  title: appLocalizations.officialSite,
                  icon: Icons.language_rounded,
                  onTap: () {
                    unawaited(
                      openUrl(
                        () => context,
                        AppLinks.officialSite,
                      ),
                    );
                  },
                  openInBrowser: true,
                ),
                ListTileItemWidget(
                  title: appLocalizations.developerPortfolio,
                  icon: Icons.person_rounded,
                  openInBrowser: true,
                  onTap: () {
                    unawaited(
                      openUrl(
                        () => context,
                        AppLinks.myWebsite,
                      ),
                    );
                  },
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            SectionCardWidget(
              children: <Widget>[
                ListTileItemWidget(
                  title: appLocalizations.feedback,
                  icon: Icons.rate_review_rounded,
                  onTap: () {
                    unawaited(
                      openUrl(
                        () => context,
                        L10n.isPortuguese(Localizations.localeOf(context))
                            ? AppLinks.feedbackFormLinkPt
                            : AppLinks.feedbackFormLinkEn,
                      ),
                    );
                  },
                  openInBrowser: true,
                ),
                ListTileItemWidget(
                  title: appLocalizations.privacyPolicy,
                  icon: Icons.shield_rounded,
                  onTap: () {
                    unawaited(
                      openUrl(
                        () => context,
                        AppLinks.privacyPolicy,
                      ),
                    );
                  },
                  openInBrowser: true,
                ),
                ListTileItemWidget(
                  title: appLocalizations.about,
                  icon: Icons.info_rounded,
                  onTap: () => showDialog<void>(
                    context: context,
                    builder: (context) => const AboutDialogWidget(),
                  ),
                ),
              ],
            ),
            SizedBox(height: floatingBarClearance + AppSpacing.lg),
          ],
        ),
      ),
    );
  }
}
