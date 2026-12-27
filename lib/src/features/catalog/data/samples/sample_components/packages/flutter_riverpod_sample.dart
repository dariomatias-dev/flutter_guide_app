import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

class _TasksNotifier extends Notifier<List<String>> {
  @override
  List<String> build() => <String>['Learn Flutter', 'Learn Riverpod'];

  void add(String task) {
    state = <String>[...state, task];
  }

  void remove(String task) {
    state = <String>[
      for (final item in state)
        if (item != task) item,
    ];
  }
}

final NotifierProvider<_TasksNotifier, List<String>> _tasksProvider =
    NotifierProvider.autoDispose<_TasksNotifier, List<String>>(
      _TasksNotifier.new,
    );

// Recomputed only when the tasks change.
final Provider<int> _taskCountProvider = Provider.autoDispose<int>((ref) {
  return ref.watch(_tasksProvider).length;
});

void main() {
  runApp(
    const ProviderScope(
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: FlutterRiverpodSample(),
      ),
    ),
  );
}

/// Sample demonstrating `FlutterRiverpodSample`.
class FlutterRiverpodSample extends ConsumerStatefulWidget {
  /// Creates a [FlutterRiverpodSample].
  const FlutterRiverpodSample({super.key});

  @override
  ConsumerState<FlutterRiverpodSample> createState() =>
      _FlutterRiverpodSampleState();
}

class _FlutterRiverpodSampleState extends ConsumerState<FlutterRiverpodSample> {
  int _nextTask = 1;

  @override
  Widget build(BuildContext context) {
    final tasks = ref.watch(_tasksProvider);
    final count = ref.watch(_taskCountProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text('Tasks: $count'),
      ),
      body: ListView.builder(
        itemCount: tasks.length,
        itemBuilder: (context, index) {
          final task = tasks[index];

          return ListTile(
            title: Text(task),
            trailing: IconButton(
              tooltip: 'Remove',
              icon: const Icon(Icons.delete_outline),
              onPressed: () {
                ref.read(_tasksProvider.notifier).remove(task);
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        tooltip: 'Add task',
        onPressed: () {
          ref.read(_tasksProvider.notifier).add('New task ${_nextTask++}');
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
