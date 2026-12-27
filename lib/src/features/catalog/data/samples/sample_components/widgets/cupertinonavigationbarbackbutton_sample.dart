import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CupertinoNavigationBarBackButtonSample(),
    ),
  );
}

/// Sample demonstrating `CupertinoNavigationBarBackButtonSample`.
class CupertinoNavigationBarBackButtonSample extends StatelessWidget {
  /// Creates a [CupertinoNavigationBarBackButtonSample].
  const CupertinoNavigationBarBackButtonSample({super.key});

  @override
  Widget build(BuildContext context) {
    return const CupertinoPageScaffold(
      child: CupertinoNavigationBarBackButton(),
    );
  }
}
