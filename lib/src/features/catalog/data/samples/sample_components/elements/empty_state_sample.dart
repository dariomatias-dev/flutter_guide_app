import 'package:material_ui/material_ui.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: EmptyStateSample(),
    ),
  );
}

/// Sample demonstrating `EmptyStateSample`.
class EmptyStateSample extends StatefulWidget {
  /// Creates an [EmptyStateSample].
  const EmptyStateSample({super.key});

  @override
  State<EmptyStateSample> createState() => _EmptyStateSampleState();
}

class _EmptyStateSampleState extends State<EmptyStateSample> {
  final _notes = <String>[];

  void _addNote() {
    setState(() => _notes.add('Note ${_notes.length + 1}'));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _notes.isEmpty
          ? EmptyState(
              icon: Icons.note_add_outlined,
              title: 'No notes yet',
              message: 'Ideas, lists and reminders you write show up here.',
              actionLabel: 'Write a note',
              onAction: _addNote,
            )
          : ListView(
              children: <Widget>[
                for (final note in _notes)
                  ListTile(
                    leading: const Icon(Icons.notes),
                    title: Text(note),
                    trailing: IconButton(
                      tooltip: 'Delete',
                      onPressed: () => setState(() => _notes.remove(note)),
                      icon: const Icon(Icons.delete_outline),
                    ),
                  ),
              ],
            ),
    );
  }
}

/// Tells why a list is empty and what to do about it.
class EmptyState extends StatelessWidget {
  /// Creates an [EmptyState].
  const EmptyState({
    required this.icon,
    required this.title,
    required this.message,
    required this.actionLabel,
    required this.onAction,
    super.key,
  });

  /// Picture of what is missing.
  final IconData icon;

  /// What is missing.
  final String title;

  /// What will show up here.
  final String message;

  /// Text of the button.
  final String actionLabel;

  /// Called when the button is tapped.
  final VoidCallback onAction;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(32),
        child: Column(
          children: <Widget>[
            CircleAvatar(
              radius: 48,
              backgroundColor: theme.colorScheme.primaryContainer,
              child: Icon(
                icon,
                size: 40,
                color: theme.colorScheme.onPrimaryContainer,
              ),
            ),
            const SizedBox(height: 24),
            Text(title, style: theme.textTheme.titleLarge),
            const SizedBox(height: 8),
            Text(
              message,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: onAction,
              icon: const Icon(Icons.add),
              label: Text(actionLabel),
            ),
          ],
        ),
      ),
    );
  }
}
