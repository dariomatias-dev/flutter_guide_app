import 'package:material_ui/material_ui.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: StreamBuilderSample(),
    ),
  );
}

/// Sample demonstrating `StreamBuilderSample`.
class StreamBuilderSample extends StatefulWidget {
  /// Creates a [StreamBuilderSample].
  const StreamBuilderSample({super.key});

  @override
  State<StreamBuilderSample> createState() => _StreamBuilderSampleState();
}

class _StreamBuilderSampleState extends State<StreamBuilderSample> {
  // Created once: a stream built inside build() would restart on every rebuild.
  late Stream<int> _countdown = _startCountdown();

  Stream<int> _startCountdown() {
    return Stream<int>.periodic(
      const Duration(seconds: 1),
      (tick) => 9 - tick,
    ).take(10);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            StreamBuilder<int>(
              stream: _countdown,
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  return Text('Error: ${snapshot.error}');
                }

                return switch (snapshot.connectionState) {
                  ConnectionState.none ||
                  ConnectionState.waiting => const CircularProgressIndicator(),
                  ConnectionState.active => Text(
                    '${snapshot.data}',
                    style: const TextStyle(fontSize: 48),
                  ),
                  ConnectionState.done => const Text(
                    'Done!',
                    style: TextStyle(fontSize: 48),
                  ),
                };
              },
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  _countdown = _startCountdown();
                });
              },
              child: const Text('Restart'),
            ),
          ],
        ),
      ),
    );
  }
}
