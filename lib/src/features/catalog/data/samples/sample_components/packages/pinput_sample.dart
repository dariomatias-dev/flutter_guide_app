import 'package:material_ui/material_ui.dart';
import 'package:pinput/pinput.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: PinputSample(),
    ),
  );
}

/// Sample demonstrating `PinputSample`.
class PinputSample extends StatefulWidget {
  /// Creates a [PinputSample].
  const PinputSample({super.key});

  @override
  State<PinputSample> createState() => _PinputSampleState();
}

class _PinputSampleState extends State<PinputSample> {
  final _pinController = TextEditingController();

  void _onCompleted(String pin) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'PIN: $pin',
        ),
        action: SnackBarAction(
          label: 'Ok',
          onPressed: () {
            _pinController.text = '';
          },
        ),
      ),
    );
  }

  @override
  void dispose() {
    _pinController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Pinput(
          controller: _pinController,
          onCompleted: _onCompleted,
        ),
      ),
    );
  }
}
