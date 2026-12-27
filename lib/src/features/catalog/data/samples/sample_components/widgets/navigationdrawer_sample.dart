import 'package:material_ui/material_ui.dart';

const _destinations = <(String, IconData)>[
  ('Inbox', Icons.inbox_outlined),
  ('Sent', Icons.send_outlined),
  ('Trash', Icons.delete_outline),
];

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: NavigationDrawerSample(),
    ),
  );
}

/// Sample demonstrating `NavigationDrawerSample`.
class NavigationDrawerSample extends StatefulWidget {
  /// Creates a [NavigationDrawerSample].
  const NavigationDrawerSample({super.key});

  @override
  State<NavigationDrawerSample> createState() => _NavigationDrawerSampleState();
}

class _NavigationDrawerSampleState extends State<NavigationDrawerSample> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('NavigationDrawer'),
      ),
      drawer: NavigationDrawer(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            _selectedIndex = index;
          });

          Navigator.pop(context);
        },
        children: <Widget>[
          const Padding(
            padding: EdgeInsets.fromLTRB(28, 24, 16, 12),
            child: Text('Mail'),
          ),
          for (final (label, icon) in _destinations)
            NavigationDrawerDestination(
              icon: Icon(icon),
              label: Text(label),
            ),
        ],
      ),
      body: Center(
        child: Text('Selected: ${_destinations[_selectedIndex].$1}'),
      ),
    );
  }
}
