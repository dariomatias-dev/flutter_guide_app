import 'package:material_ui/material_ui.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: QuantityStepperSample(),
    ),
  );
}

/// Sample demonstrating `QuantityStepperSample`.
class QuantityStepperSample extends StatefulWidget {
  /// Creates a [QuantityStepperSample].
  const QuantityStepperSample({super.key});

  @override
  State<QuantityStepperSample> createState() => _QuantityStepperSampleState();
}

class _QuantityStepperSampleState extends State<QuantityStepperSample> {
  int _tickets = 1;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Text('Tickets', style: textTheme.titleMedium),
            const SizedBox(height: 12),
            QuantityStepper(
              value: _tickets,
              min: 1,
              max: 6,
              onChanged: (value) => setState(() => _tickets = value),
            ),
            const SizedBox(height: 12),
            Text(
              r'Total: $'
              '${_tickets * 25}',
              style: textTheme.titleLarge,
            ),
            const SizedBox(height: 4),
            const Text('Up to 6 per person'),
          ],
        ),
      ),
    );
  }
}

/// Number between two buttons, which turn off at the limits.
class QuantityStepper extends StatelessWidget {
  /// Creates a [QuantityStepper].
  const QuantityStepper({
    required this.value,
    required this.min,
    required this.max,
    required this.onChanged,
    super.key,
  });

  /// Number on display.
  final int value;

  /// Lowest number allowed.
  final int min;

  /// Highest number allowed.
  final int max;

  /// Called with the new number.
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: ShapeDecoration(
        shape: const StadiumBorder(),
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          IconButton(
            tooltip: 'Remove one',
            onPressed: value > min ? () => onChanged(value - 1) : null,
            icon: const Icon(Icons.remove),
          ),
          SizedBox(
            width: 48,
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 200),
              transitionBuilder: (child, animation) => ScaleTransition(
                scale: animation,
                child: child,
              ),
              child: Text(
                '$value',
                key: ValueKey(value),
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
          ),
          IconButton(
            tooltip: 'Add one',
            onPressed: value < max ? () => onChanged(value + 1) : null,
            icon: const Icon(Icons.add),
          ),
        ],
      ),
    );
  }
}
