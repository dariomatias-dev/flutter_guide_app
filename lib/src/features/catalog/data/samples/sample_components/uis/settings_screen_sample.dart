import 'package:material_ui/material_ui.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SettingsScreenSample(),
    ),
  );
}

/// Sample demonstrating `SettingsScreenSample`.
class SettingsScreenSample extends StatefulWidget {
  /// Creates a [SettingsScreenSample].
  const SettingsScreenSample({super.key});

  @override
  State<SettingsScreenSample> createState() => _SettingsScreenSampleState();
}

class _SettingsScreenSampleState extends State<SettingsScreenSample> {
  bool _notifications = true;
  bool _sounds = false;
  bool _wifiOnly = true;
  double _textSize = 16;
  String _quality = 'High';

  Future<void> _pickQuality() async {
    final quality = await showDialog<String>(
      context: context,
      builder: (context) => SimpleDialog(
        title: const Text('Download quality'),
        children: <Widget>[
          for (final option in <String>['Low', 'Medium', 'High'])
            SimpleDialogOption(
              onPressed: () => Navigator.pop(context, option),
              child: Row(
                children: <Widget>[
                  Icon(
                    option == _quality
                        ? Icons.radio_button_checked
                        : Icons.radio_button_off,
                  ),
                  const SizedBox(width: 16),
                  Text(option),
                ],
              ),
            ),
        ],
      ),
    );

    if (quality != null && mounted) {
      setState(() => _quality = quality);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: <Widget>[
          const Card(
            margin: EdgeInsets.zero,
            child: ListTile(
              contentPadding: EdgeInsets.all(16),
              leading: CircleAvatar(radius: 28, child: Text('LR')),
              title: Text('Luca Ricci'),
              subtitle: Text('luca@example.com'),
              trailing: Icon(Icons.edit),
            ),
          ),
          SettingsGroup(
            title: 'Notifications',
            children: <Widget>[
              SwitchListTile(
                secondary: const Icon(Icons.notifications),
                title: const Text('Push notifications'),
                value: _notifications,
                onChanged: (value) => setState(() => _notifications = value),
              ),
              SwitchListTile(
                secondary: const Icon(Icons.volume_up),
                title: const Text('Sounds'),
                value: _notifications && _sounds,
                onChanged: _notifications
                    ? (value) => setState(() => _sounds = value)
                    : null,
              ),
            ],
          ),
          SettingsGroup(
            title: 'Reading',
            children: <Widget>[
              ListTile(
                leading: const Icon(Icons.format_size),
                title: Text(
                  'Text size',
                  style: TextStyle(fontSize: _textSize),
                ),
                subtitle: Slider(
                  value: _textSize,
                  min: 12,
                  max: 24,
                  divisions: 6,
                  label: '${_textSize.round()}',
                  onChanged: (value) => setState(() => _textSize = value),
                ),
              ),
            ],
          ),
          SettingsGroup(
            title: 'Downloads',
            children: <Widget>[
              SwitchListTile(
                secondary: const Icon(Icons.wifi),
                title: const Text('Wi-Fi only'),
                value: _wifiOnly,
                onChanged: (value) => setState(() => _wifiOnly = value),
              ),
              ListTile(
                onTap: _pickQuality,
                leading: const Icon(Icons.high_quality),
                title: const Text('Quality'),
                subtitle: Text(_quality),
                trailing: const Icon(Icons.chevron_right),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Title above a card with related options.
class SettingsGroup extends StatelessWidget {
  /// Creates a [SettingsGroup].
  const SettingsGroup({required this.title, required this.children, super.key});

  /// What the options have in common.
  final String title;

  /// The options.
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
          child: Text(
            title,
            style: theme.textTheme.titleSmall?.copyWith(
              color: theme.colorScheme.primary,
            ),
          ),
        ),
        Card(
          margin: EdgeInsets.zero,
          clipBehavior: Clip.antiAlias,
          child: Column(children: children),
        ),
      ],
    );
  }
}
