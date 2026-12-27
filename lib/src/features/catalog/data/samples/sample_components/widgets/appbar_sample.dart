import 'package:material_ui/material_ui.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: AppBarSample(),
    ),
  );
}

/// Sample demonstrating `AppBarSample`.
class AppBarSample extends StatelessWidget {
  /// Creates a [AppBarSample].
  const AppBarSample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppBar(
        title: const Text('Title'),
        centerTitle: true,
        actions: const <Widget>[
          Icon(
            Icons.notifications_none,
          ),
          SizedBox(width: 8),
        ],
      ),
    );
  }
}
