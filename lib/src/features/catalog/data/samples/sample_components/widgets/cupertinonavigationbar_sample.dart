import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CupertinoNavigationBarSample(),
    ),
  );
}

/// Sample demonstrating `CupertinoNavigationBarSample`.
class CupertinoNavigationBarSample extends StatelessWidget {
  /// Creates a [CupertinoNavigationBarSample].
  const CupertinoNavigationBarSample({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        middle: Text('Title'),
        trailing: Icon(
          CupertinoIcons.bell,
          size: 24,
        ),
      ),
      child: Container(),
    );
  }
}
