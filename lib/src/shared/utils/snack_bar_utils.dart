import 'package:flutter_guide/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';

/// Helpers for showing snack bars from a context or messenger key.
abstract final class SnackBarUtils {
  /// Builds the confirmation, which times out like any other: by default, an
  /// action would keep it until dismissed.
  static SnackBar _buildSnackBar(String text, String okLabel) {
    return SnackBar(
      content: Text(text),
      persist: false,
      action: SnackBarAction(
        onPressed: () {},
        label: okLabel,
      ),
    );
  }

  /// Shows a snack bar using the [ScaffoldMessenger] of [context].
  ///
  /// Replaces any snack bar still on screen: queued behind it, the message of
  /// a second quick tap would show up seconds after the action it reports.
  static void show(BuildContext context, String text) {
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        _buildSnackBar(text, AppLocalizations.of(context).ok),
      );
  }

  /// Shows a snack bar using a [ScaffoldMessengerState] key.
  static void showByKey(
    GlobalKey<ScaffoldMessengerState> scaffoldMessengerKey,
    String text,
    String okLabel,
  ) {
    scaffoldMessengerKey.currentState?.showSnackBar(
      _buildSnackBar(text, okLabel),
    );
  }
}
