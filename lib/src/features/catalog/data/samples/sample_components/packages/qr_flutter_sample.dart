import 'package:material_ui/material_ui.dart';
import 'package:qr_flutter/qr_flutter.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: QrFlutterSample(),
    ),
  );
}

/// Sample demonstrating `QrFlutterSample`.
class QrFlutterSample extends StatefulWidget {
  /// Creates a [QrFlutterSample].
  const QrFlutterSample({super.key});

  @override
  State<QrFlutterSample> createState() => _QrFlutterSampleState();
}

class _QrFlutterSampleState extends State<QrFlutterSample> {
  final _controller = TextEditingController(text: 'https://flutter.dev');

  @override
  void dispose() {
    _controller.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: <Widget>[
              ValueListenableBuilder<TextEditingValue>(
                valueListenable: _controller,
                builder: (context, value, child) {
                  return QrImageView(
                    data: value.text,
                    size: 240,
                    // Scanners need a light background, even in dark mode.
                    backgroundColor: Colors.white,
                    errorCorrectionLevel: QrErrorCorrectLevel.M,
                  );
                },
              ),
              const SizedBox(height: 24),
              TextField(
                controller: _controller,
                maxLength: 200,
                decoration: const InputDecoration(
                  labelText: 'Content',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
