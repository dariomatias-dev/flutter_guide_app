import 'package:material_ui/material_ui.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ProductDetailScreenSample(),
    ),
  );
}

const _sizes = <int>[38, 39, 40, 41, 42];

const _colors = <Color>[
  Color(0xFFE4572E),
  Color(0xFF2E86AB),
  Color(0xFF3B7A57),
];

/// Sample demonstrating `ProductDetailScreenSample`.
class ProductDetailScreenSample extends StatefulWidget {
  /// Creates a [ProductDetailScreenSample].
  const ProductDetailScreenSample({super.key});

  @override
  State<ProductDetailScreenSample> createState() =>
      _ProductDetailScreenSampleState();
}

class _ProductDetailScreenSampleState extends State<ProductDetailScreenSample> {
  Color _color = _colors.first;
  int? _size;
  bool _isFavorite = false;

  void _addToBag() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Size $_size added to the bag')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: ListView(
        children: <Widget>[
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            height: 280,
            decoration: BoxDecoration(
              color: _color,
              borderRadius: const BorderRadius.vertical(
                bottom: Radius.circular(32),
              ),
            ),
            child: Stack(
              children: <Widget>[
                const Center(
                  child: Icon(
                    Icons.directions_run,
                    size: 180,
                    color: Colors.white,
                  ),
                ),
                Positioned(
                  top: 12,
                  right: 12,
                  child: IconButton.filledTonal(
                    tooltip: 'Favorite',
                    onPressed: () => setState(() => _isFavorite = !_isFavorite),
                    icon: Icon(
                      _isFavorite ? Icons.favorite : Icons.favorite_border,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    Expanded(
                      child: Text('Trail runner', style: textTheme.titleLarge),
                    ),
                    Text(r'$119', style: textTheme.headlineSmall),
                  ],
                ),
                const SizedBox(height: 4),
                const Row(
                  children: <Widget>[
                    Icon(Icons.star, size: 18, color: Colors.amber),
                    SizedBox(width: 4),
                    Text('4.8 (236 reviews)'),
                  ],
                ),
                const SizedBox(height: 16),
                const Text(
                  'Light shoe with a grippy sole for wet trails. The upper '
                  'dries fast and the heel keeps its shape on long runs.',
                ),
                const SizedBox(height: 20),
                Text('Color', style: textTheme.titleSmall),
                const SizedBox(height: 8),
                Row(
                  children: <Widget>[
                    for (final (index, color) in _colors.indexed)
                      Padding(
                        padding: const EdgeInsets.only(right: 12),
                        child: Semantics(
                          button: true,
                          selected: color == _color,
                          label: 'Color ${index + 1}',
                          child: InkResponse(
                            onTap: () => setState(() => _color = color),
                            child: CircleAvatar(
                              backgroundColor: color,
                              child: color == _color
                                  ? const Icon(Icons.check, color: Colors.white)
                                  : null,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 20),
                Text('Size', style: textTheme.titleSmall),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  children: <Widget>[
                    for (final size in _sizes)
                      ChoiceChip(
                        label: Text('$size'),
                        selected: size == _size,
                        onSelected: (_) => setState(() => _size = size),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: SizedBox(
            height: 52,
            child: FilledButton.icon(
              onPressed: _size == null ? null : _addToBag,
              icon: const Icon(Icons.shopping_bag_outlined),
              label: Text(_size == null ? 'Pick a size' : 'Add to bag'),
            ),
          ),
        ),
      ),
    );
  }
}
