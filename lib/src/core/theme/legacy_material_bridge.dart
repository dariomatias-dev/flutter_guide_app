// The deprecations here are the point: both the bridge and the bundled
// Material exist only until every package has migrated.
// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart' as legacy;
import 'package:material_ui/material_ui.dart';

/// Lets packages that still use the Material bundled with Flutter work below
/// an app built on `material_ui`.
///
/// The two libraries have separate `Theme`, `MaterialLocalizations` and
/// `ScaffoldMessenger` classes, so without this a package that has not
/// migrated misses the app's theme or throws. Remove it, along with its use in
/// the app, once no dependency imports `package:flutter/material.dart`.
class LegacyMaterialBridge extends StatelessWidget {
  /// Creates a [LegacyMaterialBridge].
  const LegacyMaterialBridge({required this.child, super.key});

  /// Used as `MaterialApp.builder`, so it covers every route.
  static Widget builder(BuildContext context, Widget? child) =>
      LegacyMaterialBridge(child: child ?? const SizedBox.shrink());

  /// The subtree that may contain packages that have not migrated.
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return MaterialUiCompatibilityBridge(
      child: legacy.ScaffoldMessenger(child: child),
    );
  }
}
