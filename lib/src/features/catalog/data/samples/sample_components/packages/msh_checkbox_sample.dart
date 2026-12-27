import 'package:material_ui/material_ui.dart';
import 'package:msh_checkbox/msh_checkbox.dart';

const _mshCheckboxStyles = <MSHCheckboxStyle>[
  MSHCheckboxStyle.stroke,
  MSHCheckboxStyle.fillFade,
  MSHCheckboxStyle.fillScaleCheck,
  MSHCheckboxStyle.fillScaleColor,
];

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MshCheckboxSample(),
    ),
  );
}

/// Sample demonstrating `MshCheckboxSample`.
class MshCheckboxSample extends StatelessWidget {
  /// Creates a [MshCheckboxSample].
  const MshCheckboxSample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Wrap(
          direction: Axis.vertical,
          spacing: 12,
          children: List.generate(_mshCheckboxStyles.length, (index) {
            return MshCheckboxItemSample(
              style: _mshCheckboxStyles[index],
            );
          }),
        ),
      ),
    );
  }
}

/// Sample demonstrating `MshCheckboxItemSample`.
class MshCheckboxItemSample extends StatefulWidget {
  /// Creates a [MshCheckboxItemSample].
  const MshCheckboxItemSample({
    required this.style,
    super.key,
  });

  /// The [style].
  final MSHCheckboxStyle style;

  @override
  State<MshCheckboxItemSample> createState() => _MshCheckboxItemSampleState();
}

class _MshCheckboxItemSampleState extends State<MshCheckboxItemSample> {
  bool _isChecked = false;

  @override
  Widget build(BuildContext context) {
    return MSHCheckbox(
      value: _isChecked,
      size: 32,
      style: widget.style,
      colorConfig: MSHColorConfig(
        checkColor: widget.style == MSHCheckboxStyle.stroke
            ? (value) {
                return Colors.blue;
              }
            : null,
        tintColor: (value) {
          return Colors.blue;
        },
        fillColor: (value) {
          return Colors.blue;
        },
      ),
      onChanged: (selected) {
        setState(() {
          _isChecked = !_isChecked;
        });
      },
    );
  }
}
