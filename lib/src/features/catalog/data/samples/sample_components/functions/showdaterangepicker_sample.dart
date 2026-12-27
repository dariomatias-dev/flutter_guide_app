import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ShowDateRangePickerSample(),
    ),
  );
}

/// Sample demonstrating `ShowDateRangePickerSample`.
class ShowDateRangePickerSample extends StatefulWidget {
  /// Creates a [ShowDateRangePickerSample].
  const ShowDateRangePickerSample({super.key});

  @override
  State<ShowDateRangePickerSample> createState() =>
      _ShowDateRangePickerSampleState();
}

class _ShowDateRangePickerSampleState extends State<ShowDateRangePickerSample> {
  DateTimeRange? _range;

  Future<void> _showDateRangePicker() async {
    final now = DateTime.now();

    final result = await showDateRangePicker(
      context: context,
      initialDateRange: _range,
      firstDate: DateTime(now.year - 1),
      lastDate: DateTime(now.year + 2),
    );

    if (result != null) {
      setState(() {
        _range = result;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final format = DateFormat('MM/dd/yyyy');
    final range = _range;

    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            if (range != null) ...<Widget>[
              Text(
                '${format.format(range.start)} - ${format.format(range.end)}',
                style: const TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 16),
            ],
            ElevatedButton(
              onPressed: _showDateRangePicker,
              child: const Text('Select Date Range'),
            ),
          ],
        ),
      ),
    );
  }
}
