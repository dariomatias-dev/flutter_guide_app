import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CupertinoActivityIndicatorSample(),
    ),
  );
}

/// Sample demonstrating `CupertinoActivityIndicatorSample`.
class CupertinoActivityIndicatorSample extends StatelessWidget {
  /// Creates a [CupertinoActivityIndicatorSample].
  const CupertinoActivityIndicatorSample({super.key});

  @override
  Widget build(BuildContext context) {
    return const CupertinoPageScaffold(
      child: Center(
        child: CupertinoActivityIndicator(),
      ),
    );
  }
}
