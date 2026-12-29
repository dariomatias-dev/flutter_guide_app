import 'package:material_ui/material_ui.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: FilterBottomSheetSample(),
    ),
  );
}

const _sizes = <String>['S', 'M', 'L', 'XL'];

/// Options chosen in the panel.
typedef Filters = ({RangeValues price, Set<String> sizes});

const Filters _noFilters = (price: RangeValues(0, 200), sizes: <String>{});

/// Sample demonstrating `FilterBottomSheetSample`.
class FilterBottomSheetSample extends StatefulWidget {
  /// Creates a [FilterBottomSheetSample].
  const FilterBottomSheetSample({super.key});

  @override
  State<FilterBottomSheetSample> createState() =>
      _FilterBottomSheetSampleState();
}

class _FilterBottomSheetSampleState extends State<FilterBottomSheetSample> {
  Filters _filters = _noFilters;

  Future<void> _openFilters() async {
    final filters = await showModalBottomSheet<Filters>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (context) => FilterSheet(initial: _filters),
    );

    if (filters != null && mounted) {
      setState(() => _filters = filters);
    }
  }

  @override
  Widget build(BuildContext context) {
    final price = _filters.price;
    final sizes = _filters.sizes;

    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Text(
              r'Price: $'
              '${price.start.round()} to ${price.end.round()}',
            ),
            const SizedBox(height: 4),
            Text('Sizes: ${sizes.isEmpty ? 'any' : sizes.join(', ')}'),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: _openFilters,
              icon: const Icon(Icons.tune),
              label: const Text('Filters'),
            ),
          ],
        ),
      ),
    );
  }
}

/// Panel that edits a copy of the filters and returns it when applied.
class FilterSheet extends StatefulWidget {
  /// Creates a [FilterSheet].
  const FilterSheet({required this.initial, super.key});

  /// Filters in use when the panel opens.
  final Filters initial;

  @override
  State<FilterSheet> createState() => _FilterSheetState();
}

class _FilterSheetState extends State<FilterSheet> {
  late RangeValues _price = widget.initial.price;
  late Set<String> _selected = {...widget.initial.sizes};

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(24, 0, 24, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text('Price', style: textTheme.titleMedium),
            RangeSlider(
              values: _price,
              max: 200,
              divisions: 20,
              labels: RangeLabels(
                '${_price.start.round()}',
                '${_price.end.round()}',
              ),
              onChanged: (price) => setState(() => _price = price),
            ),
            const SizedBox(height: 8),
            Text('Size', style: textTheme.titleMedium),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: <Widget>[
                for (final size in _sizes)
                  FilterChip(
                    label: Text(size),
                    selected: _selected.contains(size),
                    onSelected: (isSelected) => setState(() {
                      isSelected ? _selected.add(size) : _selected.remove(size);
                    }),
                  ),
              ],
            ),
            const SizedBox(height: 24),
            Row(
              children: <Widget>[
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => setState(() {
                      _price = _noFilters.price;
                      _selected = <String>{};
                    }),
                    child: const Text('Clear'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: FilledButton(
                    onPressed: () => Navigator.pop<Filters>(
                      context,
                      (price: _price, sizes: _selected),
                    ),
                    child: const Text('Apply'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
