import 'package:material_ui/material_ui.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: PopScopeSample(),
    ),
  );
}

/// Sample demonstrating `PopScopeSample`.
class PopScopeSample extends StatelessWidget {
  /// Creates a [PopScopeSample].
  const PopScopeSample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ElevatedButton(
          onPressed: () async {
            await Navigator.push(
              context,
              MaterialPageRoute<void>(
                builder: (context) => const _EditScreen(),
              ),
            );
          },
          child: const Text('Open editor'),
        ),
      ),
    );
  }
}

class _EditScreen extends StatefulWidget {
  const _EditScreen();

  @override
  State<_EditScreen> createState() => _EditScreenState();
}

class _EditScreenState extends State<_EditScreen> {
  String _text = '';

  Future<void> _confirmDiscard() async {
    final discard = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Discard changes?'),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.pop(context, false);
              },
              child: const Text('Keep editing'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context, true);
              },
              child: const Text('Discard'),
            ),
          ],
        );
      },
    );

    if ((discard ?? false) && mounted) {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope<void>(
      canPop: _text.isEmpty,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) {
          return;
        }

        await _confirmDiscard();
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Edit'),
        ),
        body: Padding(
          padding: const EdgeInsets.all(24),
          child: TextField(
            decoration: const InputDecoration(
              labelText: 'Type something, then go back',
            ),
            onChanged: (value) {
              setState(() {
                _text = value;
              });
            },
          ),
        ),
      ),
    );
  }
}
