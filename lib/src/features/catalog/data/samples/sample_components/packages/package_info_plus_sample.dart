import 'package:material_ui/material_ui.dart';
import 'package:package_info_plus/package_info_plus.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: PackageInfoPlusSample(),
    ),
  );
}

/// Sample demonstrating `PackageInfoPlusSample`.
class PackageInfoPlusSample extends StatefulWidget {
  /// Creates a [PackageInfoPlusSample].
  const PackageInfoPlusSample({super.key});

  @override
  State<PackageInfoPlusSample> createState() => _PackageInfoPlusSampleState();
}

class _PackageInfoPlusSampleState extends State<PackageInfoPlusSample> {
  final Future<PackageInfo> _packageInfo = PackageInfo.fromPlatform();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: FutureBuilder<PackageInfo>(
          future: _packageInfo,
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return Center(
                child: Text('Error: ${snapshot.error}'),
              );
            }

            final info = snapshot.data;

            if (info == null) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }

            return ListView(
              children: <Widget>[
                for (final (label, value) in <(String, String)>[
                  ('App name', info.appName),
                  ('Package name', info.packageName),
                  ('Version', info.version),
                  ('Build number', info.buildNumber),
                  ('Installer store', info.installerStore ?? 'Unknown'),
                ])
                  ListTile(
                    title: Text(label),
                    subtitle: Text(value),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}
