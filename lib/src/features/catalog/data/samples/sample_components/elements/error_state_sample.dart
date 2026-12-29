import 'package:material_ui/material_ui.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ErrorStateSample(),
    ),
  );
}

/// Sample demonstrating `ErrorStateSample`.
class ErrorStateSample extends StatefulWidget {
  /// Creates an [ErrorStateSample].
  const ErrorStateSample({super.key});

  @override
  State<ErrorStateSample> createState() => _ErrorStateSampleState();
}

class _ErrorStateSampleState extends State<ErrorStateSample> {
  int _attempts = 0;
  late Future<List<String>> _cities = _loadCities();

  /// Fails on the first two attempts, like a bad connection.
  Future<List<String>> _loadCities() async {
    await Future<void>.delayed(const Duration(seconds: 1));
    _attempts++;

    if (_attempts < 3) {
      throw Exception('No connection');
    }

    return <String>['Lisbon', 'Montevideo', 'Nairobi', 'Osaka'];
  }

  void _retry() {
    setState(() {
      _cities = _loadCities();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder<List<String>>(
        future: _cities,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return ErrorState(
              message: 'Check your connection. Attempt $_attempts failed.',
              onRetry: _retry,
            );
          }

          return ListView(
            children: <Widget>[
              for (final city in snapshot.requireData)
                ListTile(
                  leading: const Icon(Icons.location_city),
                  title: Text(city),
                ),
            ],
          );
        },
      ),
    );
  }
}

/// Says that something failed and offers to try again.
class ErrorState extends StatelessWidget {
  /// Creates an [ErrorState].
  const ErrorState({
    required this.message,
    required this.onRetry,
    super.key,
  });

  /// What went wrong, in words the user understands.
  final String message;

  /// Called when the button is tapped.
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Center(
      child: Container(
        margin: const EdgeInsets.all(24),
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: theme.colorScheme.errorContainer,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Icon(
              Icons.cloud_off,
              size: 48,
              color: theme.colorScheme.onErrorContainer,
            ),
            const SizedBox(height: 16),
            Text(
              'Could not load the cities',
              textAlign: TextAlign.center,
              style: theme.textTheme.titleMedium?.copyWith(
                color: theme.colorScheme.onErrorContainer,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyle(color: theme.colorScheme.onErrorContainer),
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh),
              label: const Text('Try again'),
            ),
          ],
        ),
      ),
    );
  }
}
