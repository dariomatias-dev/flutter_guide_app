import 'package:material_ui/material_ui.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: DashboardScreenSample(),
    ),
  );
}

const _sales = <double>[0.45, 0.6, 0.38, 0.72, 0.55, 0.9, 0.78];
const _days = <String>['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

const _activity = <({String name, String time, String amount})>[
  (name: 'Order #1042', time: '2 min ago', amount: r'+$84.00'),
  (name: 'Refund #0987', time: '1 h ago', amount: r'-$19.90'),
  (name: 'Order #1041', time: '3 h ago', amount: r'+$132.50'),
];

/// Sample demonstrating `DashboardScreenSample`.
class DashboardScreenSample extends StatelessWidget {
  /// Creates a [DashboardScreenSample].
  const DashboardScreenSample({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: <Widget>[
          Text('Good morning, Ana', style: textTheme.headlineSmall),
          const SizedBox(height: 4),
          const Text('Here is how the store is doing this week.'),
          const SizedBox(height: 16),
          const Row(
            children: <Widget>[
              Expanded(
                child: MetricCard(
                  icon: Icons.payments,
                  color: Color(0xFF2E7D32),
                  label: 'Revenue',
                  value: r'$8,240',
                  change: '+12%',
                ),
              ),
              SizedBox(width: 12),
              Expanded(
                child: MetricCard(
                  icon: Icons.shopping_bag,
                  color: Color(0xFF1565C0),
                  label: 'Orders',
                  value: '186',
                  change: '+4%',
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Card(
            margin: EdgeInsets.zero,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text('Sales by day', style: textTheme.titleMedium),
                  const SizedBox(height: 16),
                  const SizedBox(height: 160, child: SalesChart()),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text('Recent activity', style: textTheme.titleMedium),
          for (final item in _activity)
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: CircleAvatar(
                child: Icon(
                  item.amount.startsWith('+')
                      ? Icons.arrow_downward
                      : Icons.arrow_upward,
                ),
              ),
              title: Text(item.name),
              subtitle: Text(item.time),
              trailing: Text(item.amount, style: textTheme.titleSmall),
            ),
        ],
      ),
    );
  }
}

/// Card with one number and how much it changed.
class MetricCard extends StatelessWidget {
  /// Creates a [MetricCard].
  const MetricCard({
    required this.icon,
    required this.color,
    required this.label,
    required this.value,
    required this.change,
    super.key,
  });

  /// Picture of the metric.
  final IconData icon;

  /// Background of the card.
  final Color color;

  /// Name of the metric.
  final String label;

  /// Current value.
  final String value;

  /// Difference from last week.
  final String change;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(16),
      ),
      child: DefaultTextStyle.merge(
        style: const TextStyle(color: Colors.white),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Icon(icon, color: Colors.white),
            const SizedBox(height: 16),
            Text(
              value,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            Text('$label  $change'),
          ],
        ),
      ),
    );
  }
}

/// One bar for each day of the week.
class SalesChart extends StatelessWidget {
  /// Creates a [SalesChart].
  const SalesChart({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Row(
      children: <Widget>[
        for (final (index, share) in _sales.indexed)
          Expanded(
            child: Column(
              children: <Widget>[
                Expanded(
                  child: FractionallySizedBox(
                    alignment: Alignment.bottomCenter,
                    heightFactor: share,
                    widthFactor: 0.5,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: colorScheme.primary,
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  _days[index],
                  style: Theme.of(context).textTheme.labelSmall,
                ),
              ],
            ),
          ),
      ],
    );
  }
}
