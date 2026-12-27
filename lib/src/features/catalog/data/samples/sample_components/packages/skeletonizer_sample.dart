import 'package:material_ui/material_ui.dart';
import 'package:skeletonizer/skeletonizer.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SkeletonizerSample(),
    ),
  );
}

/// Sample demonstrating `SkeletonizerSample`.
class SkeletonizerSample extends StatefulWidget {
  /// Creates a [SkeletonizerSample].
  const SkeletonizerSample({super.key});

  @override
  State<SkeletonizerSample> createState() => _SkeletonizerSampleState();
}

class _SkeletonizerSampleState extends State<SkeletonizerSample> {
  bool _loading = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: <Widget>[
            SwitchListTile(
              title: const Text('Loading'),
              value: _loading,
              onChanged: (value) {
                setState(() {
                  _loading = value;
                });
              },
            ),
            Expanded(
              child: Skeletonizer(
                // The skeleton is drawn from the real layout below.
                enabled: _loading,
                child: ListView.builder(
                  itemCount: 8,
                  itemBuilder: (context, index) {
                    return Card(
                      margin: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 6,
                      ),
                      child: ListTile(
                        leading: const CircleAvatar(
                          child: Icon(Icons.person),
                        ),
                        title: Text('Contact number ${index + 1}'),
                        subtitle: const Text('Available for new projects'),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
