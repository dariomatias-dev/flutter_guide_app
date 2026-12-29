import 'package:material_ui/material_ui.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: BarChartSample(),
    ),
  );
}

const _weeks = <Map<String, int>>[
  <String, int>{
    'M': 32,
    'T': 58,
    'W': 41,
    'Th': 76,
    'F': 64,
    'S': 90,
    'Su': 22,
  },
  <String, int>{
    'M': 70,
    'T': 35,
    'W': 88,
    'Th': 52,
    'F': 27,
    'S': 61,
    'Su': 80,
  },
];

/// Sample demonstrating `BarChartSample`.
class BarChartSample extends StatefulWidget {
  /// Creates a [BarChartSample].
  const BarChartSample({super.key});

  @override
  State<BarChartSample> createState() => _BarChartSampleState();
}

class _BarChartSampleState extends State<BarChartSample> {
  int _week = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Text(
                'Minutes read per day',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 24),
              SizedBox(height: 220, child: BarChart(values: _weeks[_week])),
              const SizedBox(height: 24),
              SegmentedButton<int>(
                segments: const <ButtonSegment<int>>[
                  ButtonSegment(value: 0, label: Text('This week')),
                  ButtonSegment(value: 1, label: Text('Last week')),
                ],
                selected: <int>{_week},
                onSelectionChanged: (weeks) =>
                    setState(() => _week = weeks.first),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Bars as tall as their share of the highest value.
class BarChart extends StatelessWidget {
  /// Creates a [BarChart].
  const BarChart({required this.values, super.key});

  /// Value of each bar, by label.
  final Map<String, int> values;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final highest = values.values.reduce((a, b) => a > b ? a : b);

    return Row(
      children: <Widget>[
        for (final MapEntry(key: label, :value) in values.entries)
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6),
              child: Column(
                children: <Widget>[
                  Text('$value', style: Theme.of(context).textTheme.labelSmall),
                  const SizedBox(height: 4),
                  Expanded(
                    child: Align(
                      alignment: Alignment.bottomCenter,
                      child: AnimatedFractionallySizedBox(
                        duration: const Duration(milliseconds: 500),
                        curve: Curves.easeOutCubic,
                        heightFactor: value / highest,
                        widthFactor: 1,
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            color: value == highest
                                ? colorScheme.primary
                                : colorScheme.primaryContainer,
                            borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(8),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(label),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
