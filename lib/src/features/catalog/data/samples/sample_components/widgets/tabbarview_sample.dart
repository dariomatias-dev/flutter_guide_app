import 'package:material_ui/material_ui.dart';

const _tabs = <(String, IconData)>[
  ('Home', Icons.home_outlined),
  ('Search', Icons.search),
  ('Profile', Icons.person_outline),
];

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: TabBarViewSample(),
    ),
  );
}

/// Sample demonstrating `TabBarViewSample`.
class TabBarViewSample extends StatelessWidget {
  /// Creates a [TabBarViewSample].
  const TabBarViewSample({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: _tabs.length,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('TabBarView'),
          bottom: TabBar(
            tabs: <Widget>[
              for (final (label, icon) in _tabs)
                Tab(
                  icon: Icon(icon),
                  text: label,
                ),
            ],
          ),
        ),
        body: TabBarView(
          children: <Widget>[
            for (final (label, icon) in _tabs)
              Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    Icon(icon, size: 64),
                    const SizedBox(height: 8),
                    Text('$label page'),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
