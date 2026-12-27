import 'dart:async';

import 'package:app_ui/app_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_guide/l10n/app_localizations.dart';
import 'package:flutter_guide/src/core/shell/widgets/root_app_bar/select_favorite_screen_dialog/select_favorite_screen_dialog_widget.dart';
import 'package:flutter_guide/src/shared/widgets/standard_app_bar_widget.dart';

/// Top app bar shown on the root navigation shell.
class RootAppBarWidget extends StatefulWidget implements PreferredSizeWidget {
  /// Creates a [RootAppBarWidget].
  const RootAppBarWidget({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  State<RootAppBarWidget> createState() => _RootAppBarWidgetState();
}

class _RootAppBarWidgetState extends State<RootAppBarWidget> {
  void showSelectFavoriteScreenDialog() {
    unawaited(
      showDialog<void>(
        context: context,
        builder: (context) {
          return const SelectFavoriteScreenDialogWidget();
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return StandardAppBarWidget(
      showBackButton: false,
      title: Row(
        children: <Widget>[
          Image.asset(
            'assets/icons/flutter_guide_icon.png',
            width: 24,
            height: 24,
            fit: BoxFit.cover,
            excludeFromSemantics: true,
          ),
          const SizedBox(width: AppSpacing.md),
          Text(
            'FlutterGuide',
            style: Theme.of(context).textTheme.titleLarge,
          ),
        ],
      ),
      actions: <Widget>[
        IconButtonWidget(
          onTap: showSelectFavoriteScreenDialog,
          icon: Icons.bookmarks_outlined,
          tooltip: AppLocalizations.of(context).favorites,
        ),
        const SizedBox(width: 4),
      ],
    );
  }
}
