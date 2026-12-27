import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ConnectivityPlusSample(),
    ),
  );
}

/// Sample demonstrating `ConnectivityPlusSample`.
class ConnectivityPlusSample extends StatefulWidget {
  /// Creates a [ConnectivityPlusSample].
  const ConnectivityPlusSample({super.key});

  @override
  State<ConnectivityPlusSample> createState() => _ConnectivityPlusSampleState();
}

class _ConnectivityPlusSampleState extends State<ConnectivityPlusSample> {
  final Stream<List<ConnectivityResult>> _connectivity = _watch();

  static Stream<List<ConnectivityResult>> _watch() async* {
    final connectivity = Connectivity();

    yield await connectivity.checkConnectivity();
    yield* connectivity.onConnectivityChanged;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: StreamBuilder<List<ConnectivityResult>>(
          stream: _connectivity,
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return Text('Error: ${snapshot.error}');
            }

            final results = snapshot.data;

            if (results == null) {
              return const CircularProgressIndicator();
            }

            final isOffline = results.contains(ConnectivityResult.none);

            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Icon(
                  isOffline ? Icons.wifi_off : Icons.wifi,
                  size: 80,
                  color: isOffline ? Colors.red : Colors.green,
                ),
                const SizedBox(height: 16),
                Text(
                  results.map((result) => result.name).join(', '),
                  style: const TextStyle(fontSize: 20),
                ),
                const SizedBox(height: 8),
                // A connected network may still have no internet access.
                const Text('Turn airplane mode on to see it change'),
              ],
            );
          },
        ),
      ),
    );
  }
}
