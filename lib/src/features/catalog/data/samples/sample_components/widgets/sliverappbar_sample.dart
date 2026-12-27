import 'package:material_ui/material_ui.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SliverAppBarSample(),
    ),
  );
}

/// Sample demonstrating `SliverAppBarSample`.
class SliverAppBarSample extends StatelessWidget {
  /// Creates a [SliverAppBarSample].
  const SliverAppBarSample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: <Widget>[
          SliverAppBar(
            pinned: true,
            expandedHeight: 200,
            backgroundColor: Colors.blue,
            foregroundColor: Colors.white,
            flexibleSpace: FlexibleSpaceBar(
              title: const Text(
                'SliverAppBar',
                style: TextStyle(color: Colors.white),
              ),
              background: ColoredBox(
                color: Colors.blue.shade800,
                child: const Center(
                  child: FlutterLogo(size: 80),
                ),
              ),
            ),
          ),
          SliverList.builder(
            itemCount: 30,
            itemBuilder: (context, index) {
              return ListTile(
                title: Text('Item ${index + 1}'),
              );
            },
          ),
        ],
      ),
    );
  }
}
