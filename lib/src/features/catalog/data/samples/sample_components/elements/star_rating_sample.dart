import 'package:material_ui/material_ui.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: StarRatingSample(),
    ),
  );
}

/// Sample demonstrating `StarRatingSample`.
class StarRatingSample extends StatefulWidget {
  /// Creates a [StarRatingSample].
  const StarRatingSample({super.key});

  @override
  State<StarRatingSample> createState() => _StarRatingSampleState();
}

class _StarRatingSampleState extends State<StarRatingSample> {
  double _rating = 3.5;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Text(
              _rating.toStringAsFixed(1),
              style: Theme.of(context).textTheme.displayMedium,
            ),
            const SizedBox(height: 8),
            StarRating(
              value: _rating,
              onChanged: (value) => setState(() => _rating = value),
            ),
            const SizedBox(height: 16),
            const Text('Tap or drag across the stars'),
          ],
        ),
      ),
    );
  }
}

/// Row of five stars that picks a score in steps of half a star.
class StarRating extends StatelessWidget {
  /// Creates a [StarRating].
  const StarRating({
    required this.value,
    required this.onChanged,
    super.key,
  });

  /// Score on display, from 0.5 to 5.
  final double value;

  /// Called with the new score.
  final ValueChanged<double> onChanged;

  static const _starSize = 48.0;

  void _pick(Offset position) {
    final halves = (position.dx / _starSize * 2).ceil().clamp(1, 10);

    onChanged(halves / 2);
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      slider: true,
      label: 'Rating',
      value: '$value of 5',
      increasedValue: '${(value + 0.5).clamp(0.5, 5)} of 5',
      decreasedValue: '${(value - 0.5).clamp(0.5, 5)} of 5',
      onIncrease: () => onChanged((value + 0.5).clamp(0.5, 5)),
      onDecrease: () => onChanged((value - 0.5).clamp(0.5, 5)),
      child: GestureDetector(
        onTapDown: (details) => _pick(details.localPosition),
        onHorizontalDragUpdate: (details) => _pick(details.localPosition),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            for (var star = 1; star <= 5; star++)
              Icon(
                value >= star
                    ? Icons.star_rounded
                    : value >= star - 0.5
                    ? Icons.star_half_rounded
                    : Icons.star_outline_rounded,
                size: _starSize,
                color: Colors.amber.shade700,
              ),
          ],
        ),
      ),
    );
  }
}
