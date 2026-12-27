import 'package:logger/logger.dart';
import 'package:material_ui/material_ui.dart';
import 'package:share_plus/share_plus.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SharePlusSample(),
    ),
  );
}

/// Sample demonstrating `SharePlusSample`.
class SharePlusSample extends StatefulWidget {
  /// Creates a [SharePlusSample].
  const SharePlusSample({super.key});

  @override
  State<SharePlusSample> createState() => _SharePlusSampleState();
}

class _SharePlusSampleState extends State<SharePlusSample> {
  final _logger = Logger();

  Future<void> _shareText() async {
    try {
      final result = await SharePlus.instance.share(
        ShareParams(text: 'https://flutterguide.app/'),
      );

      if (result.status == ShareResultStatus.dismissed ||
          result.status == ShareResultStatus.unavailable) {
        _logger.e(
          'Warning Log',
          error: result.raw,
        );
      }
    } on Object catch (err, stackTrace) {
      _logger.e(
        'Error Log',
        error: err,
        stackTrace: stackTrace,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ElevatedButton(
          onPressed: _shareText,
          child: const Text(
            'Share URL',
          ),
        ),
      ),
    );
  }
}
