import 'package:material_ui/material_ui.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SliverPersistentHeaderSample(),
    ),
  );
}

/// Sample demonstrating `SliverPersistentHeaderSample`.
class SliverPersistentHeaderSample extends StatelessWidget {
  /// Creates a [SliverPersistentHeaderSample].
  const SliverPersistentHeaderSample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: <Widget>[
          for (final section in <String>['A', 'B', 'C']) ...<Widget>[
            SliverPersistentHeader(
              pinned: true,
              delegate: _SectionHeaderDelegate(title: 'Section $section'),
            ),
            SliverList.builder(
              itemCount: 12,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text('Item $section${index + 1}'),
                );
              },
            ),
          ],
        ],
      ),
    );
  }
}

class _SectionHeaderDelegate extends SliverPersistentHeaderDelegate {
  const _SectionHeaderDelegate({required this.title});

  final String title;

  @override
  double get maxExtent => 96;

  @override
  double get minExtent => 48;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    // 0 when fully expanded, 1 when fully collapsed.
    final progress = (shrinkOffset / (maxExtent - minExtent)).clamp(0.0, 1.0);

    return Container(
      color: Colors.blue,
      alignment: Alignment.centerLeft,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Text(
        title,
        style: TextStyle(
          color: Colors.white,
          fontSize: 28 - 10 * progress,
        ),
      ),
    );
  }

  @override
  bool shouldRebuild(_SectionHeaderDelegate oldDelegate) {
    return title != oldDelegate.title;
  }
}
