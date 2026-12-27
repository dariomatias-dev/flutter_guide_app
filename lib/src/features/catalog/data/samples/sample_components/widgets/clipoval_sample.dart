import 'package:material_ui/material_ui.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ClipOvalSample(),
    ),
  );
}

/// Sample demonstrating `ClipOvalSample`.
class ClipOvalSample extends StatelessWidget {
  /// Creates a [ClipOvalSample].
  const ClipOvalSample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ClipOval(
          child: Container(
            color: Colors.blue,
            width: 100,
            height: 100,
          ),
        ),
      ),
    );
  }
}
