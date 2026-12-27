import 'package:device_info_plus/device_info_plus.dart';
import 'package:material_ui/material_ui.dart';

enum _Device {
  android,
  ios,
  windows,
  macos,
  linux,
}

class _DeviceModel {
  const _DeviceModel({
    required this.name,
    required this.device,
  });

  /// The [name].
  final String name;

  /// The [device].
  final _Device device;
}

const _devices = <_DeviceModel>[
  _DeviceModel(
    name: 'Android',
    device: _Device.android,
  ),
  _DeviceModel(
    name: 'iOS',
    device: _Device.ios,
  ),
  _DeviceModel(
    name: 'Windows',
    device: _Device.windows,
  ),
  _DeviceModel(
    name: 'MacOS',
    device: _Device.macos,
  ),
  _DeviceModel(
    name: 'Linux',
    device: _Device.linux,
  ),
];

class _DeviceInfo {
  const _DeviceInfo({
    required this.id,
    required this.name,
  });

  /// The [id].
  final String id;

  /// The [name].
  final String name;
}

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: DeviceInfoPlusSample(),
    ),
  );
}

/// Sample demonstrating `DeviceInfoPlusSample`.
class DeviceInfoPlusSample extends StatefulWidget {
  /// Creates a [DeviceInfoPlusSample].
  const DeviceInfoPlusSample({super.key});

  @override
  State<DeviceInfoPlusSample> createState() => _DeviceInfoPlusSampleState();
}

class _DeviceInfoPlusSampleState extends State<DeviceInfoPlusSample> {
  _DeviceModel _selectDevice = _devices.first;

  Future<_DeviceInfo?> _getDeviceInfo() async {
    final deviceInfo = DeviceInfoPlugin();

    var deviceId = '';
    var deviceName = '';

    try {
      switch (_selectDevice.device) {
        case _Device.android:
          final androidInfo = await deviceInfo.androidInfo;
          deviceId = androidInfo.id;
          deviceName = androidInfo.model;
        case _Device.ios:
          final iosInfo = await deviceInfo.iosInfo;
          deviceId = iosInfo.identifierForVendor ?? '';
          deviceName = iosInfo.name;
        case _Device.windows:
          final windowsInfo = await deviceInfo.windowsInfo;
          deviceId = windowsInfo.deviceId;
          deviceName = windowsInfo.computerName;
        case _Device.macos:
          final macOsInfo = await deviceInfo.macOsInfo;
          deviceId = macOsInfo.systemGUID ?? '';
          deviceName = macOsInfo.computerName;
        case _Device.linux:
          final linuxInfo = await deviceInfo.linuxInfo;
          deviceId = linuxInfo.id;
          deviceName = linuxInfo.name;
      }

      return _DeviceInfo(
        id: deviceId,
        name: deviceName,
      );
    } on Object {
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                const Text(
                  'Device:',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(width: 10),
                DropdownButtonHideUnderline(
                  child: DropdownButton(
                    value: _selectDevice,
                    items: List.generate(_devices.length, (index) {
                      final device = _devices[index];

                      return DropdownMenuItem(
                        value: device,
                        child: Text(
                          device.name,
                        ),
                      );
                    }),
                    onChanged: (value) {
                      setState(() {
                        _selectDevice = value!;
                      });
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 28),
            FutureBuilder(
              future: _getDeviceInfo(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const CircularProgressIndicator();
                } else if (snapshot.data == null) {
                  return const Center(
                    child: Text(
                      'There was a problem fetching the data.',
                    ),
                  );
                }

                return Column(
                  children: <Widget>[
                    Text(
                      'Device ID: ${snapshot.data!.name}',
                    ),
                    Text(
                      'Name/Model: ${snapshot.data!.name}',
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
