import 'package:material_ui/material_ui.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SkeletonLoaderSample(),
    ),
  );
}

/// Sample demonstrating `SkeletonLoaderSample`.
class SkeletonLoaderSample extends StatefulWidget {
  /// Creates a [SkeletonLoaderSample].
  const SkeletonLoaderSample({super.key});

  @override
  State<SkeletonLoaderSample> createState() => _SkeletonLoaderSampleState();
}

class _SkeletonLoaderSampleState extends State<SkeletonLoaderSample> {
  bool _isLoading = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView.builder(
        padding: const EdgeInsets.only(bottom: 96),
        itemCount: 8,
        itemBuilder: (context, index) {
          if (_isLoading) {
            return const ListTile(
              leading: Skeleton(width: 40, height: 40, radius: 20),
              title: Align(
                alignment: Alignment.centerLeft,
                child: Skeleton(width: 140, height: 14),
              ),
              subtitle: Padding(
                padding: EdgeInsets.only(top: 8),
                child: Skeleton(height: 12),
              ),
            );
          }

          return ListTile(
            leading: CircleAvatar(child: Text('${index + 1}')),
            title: Text('Contact ${index + 1}'),
            subtitle: Text('contact${index + 1}@example.com'),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => setState(() => _isLoading = !_isLoading),
        label: Text(_isLoading ? 'Show content' : 'Load again'),
      ),
    );
  }
}

/// Pulsing block with the size of the content that is loading.
class Skeleton extends StatefulWidget {
  /// Creates a [Skeleton].
  const Skeleton({
    required this.height,
    this.width = double.infinity,
    this.radius = 6,
    super.key,
  });

  /// Height of the block.
  final double height;

  /// Width of the block, which fills the parent by default.
  final double width;

  /// Radius of the corners.
  final double radius;

  @override
  State<Skeleton> createState() => _SkeletonState();
}

class _SkeletonState extends State<Skeleton>
    with SingleTickerProviderStateMixin {
  late final _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
    lowerBound: 0.35,
  )..repeat(reverse: true);

  @override
  void dispose() {
    _controller.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _controller,
      child: Container(
        width: widget.width,
        height: widget.height,
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(widget.radius),
        ),
      ),
    );
  }
}
