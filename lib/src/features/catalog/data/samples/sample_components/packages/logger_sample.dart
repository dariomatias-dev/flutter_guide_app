import 'package:logger/logger.dart';
import 'package:material_ui/material_ui.dart';

/// Sends each log to the console and to the screen.
class _ScreenOutput extends LogOutput {
  _ScreenOutput(this.onLines);

  final void Function(List<String> lines) onLines;

  @override
  void output(OutputEvent event) {
    event.lines.forEach(debugPrint);
    onLines(event.lines);
  }
}

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoggerSample(),
    ),
  );
}

/// Sample demonstrating `LoggerSample`.
class LoggerSample extends StatefulWidget {
  /// Creates a [LoggerSample].
  const LoggerSample({super.key});

  @override
  State<LoggerSample> createState() => _LoggerSampleState();
}

class _LoggerSampleState extends State<LoggerSample> {
  final List<String> _lines = <String>[];

  late final Logger _logger = Logger(
    // The default filter drops every log in a release build.
    filter: ProductionFilter(),
    printer: SimplePrinter(colors: false),
    output: _ScreenOutput((lines) {
      setState(() {
        _lines.addAll(lines);
      });
    }),
  );

  void _logError() {
    try {
      int.parse('not a number');
    } on FormatException catch (error, stackTrace) {
      _logger.e('Parsing failed', error: error, stackTrace: stackTrace);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Wrap(
                spacing: 8,
                runSpacing: 8,
                alignment: WrapAlignment.center,
                children: <Widget>[
                  ElevatedButton(
                    onPressed: () {
                      _logger.d('Cache hit');
                    },
                    child: const Text('Debug'),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      _logger.i('User signed in');
                    },
                    child: const Text('Info'),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      _logger.w('Slow response');
                    },
                    child: const Text('Warning'),
                  ),
                  ElevatedButton(
                    onPressed: _logError,
                    child: const Text('Error'),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Expanded(
                child: ListView.builder(
                  itemCount: _lines.length,
                  itemBuilder: (context, index) {
                    return Text(
                      _lines[index],
                      style: const TextStyle(fontFamily: 'monospace'),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
