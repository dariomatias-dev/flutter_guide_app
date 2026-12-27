import 'package:battery_plus/battery_plus.dart';
import 'package:logger/logger.dart';
import 'package:material_ui/material_ui.dart';

final _battery = Battery();

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: BatteryPlusSample(),
    ),
  );
}

/// Sample demonstrating `BatteryPlusSample`.
class BatteryPlusSample extends StatefulWidget {
  /// Creates a [BatteryPlusSample].
  const BatteryPlusSample({super.key});

  @override
  State<BatteryPlusSample> createState() => _BatteryPlusSampleState();
}

class _BatteryPlusSampleState extends State<BatteryPlusSample> {
  final _logger = Logger();

  late int _batteryLevel;
  late bool _isInBatterySaveMode;
  BatteryState? _batteryState;

  Future<void> _getBatteryInfos() async {
    try {
      _batteryLevel = await _battery.batteryLevel;
      _isInBatterySaveMode = await _battery.isInBatterySaveMode;
    } on Object catch (err, stackTrace) {
      _logger.e(
        'Error Log',
        error: err,
        stackTrace: stackTrace,
      );
    }
  }

  void _onBatteryStateChanged(
    BatteryState state,
  ) {
    if (mounted) {
      setState(() {
        _batteryState = state;
      });
    }
  }

  @override
  void initState() {
    _battery.onBatteryStateChanged.listen(_onBatteryStateChanged);

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 8,
        ),
        child: FutureBuilder(
          future: _getBatteryInfos(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            } else if (snapshot.hasError) {
              return const Center(
                child: Text(
                  'Error fetching data.',
                ),
              );
            }

            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  Text(
                    'Battery Level: $_batteryLevel%',
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  Text(
                    'Device in battery saving mode: '
                    '${_isInBatterySaveMode ? 'Yes' : 'No'}.',
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  Text(
                    'Battery State: ${_batteryState?.name}',
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
