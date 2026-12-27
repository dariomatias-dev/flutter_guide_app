import 'package:material_ui/material_ui.dart';

const _colors = <Color>[
  Colors.blue,
  Colors.yellow,
  Colors.red,
];

final List<Container> _rowItems = List.generate(_colors.length, (index) {
  return Container(
    width: 50,
    height: 50,
    color: _colors[index],
  );
});

/// MainAxisAlignment
class _MainAxisAlignmentModel {
  const _MainAxisAlignmentModel({
    required this.name,
    required this.mainAxisAlignment,
  });

  /// The [name].
  final String name;

  /// The [mainAxisAlignment].
  final MainAxisAlignment mainAxisAlignment;
}

const _mainAxisAlignments = <_MainAxisAlignmentModel>[
  _MainAxisAlignmentModel(
    name: 'Center',
    mainAxisAlignment: MainAxisAlignment.center,
  ),
  _MainAxisAlignmentModel(
    name: 'End',
    mainAxisAlignment: MainAxisAlignment.end,
  ),
  _MainAxisAlignmentModel(
    name: 'SpaceAround',
    mainAxisAlignment: MainAxisAlignment.spaceAround,
  ),
  _MainAxisAlignmentModel(
    name: 'SpaceBetween',
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
  ),
  _MainAxisAlignmentModel(
    name: 'SpaceEvenly',
    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
  ),
  _MainAxisAlignmentModel(
    name: 'Start',
    mainAxisAlignment: MainAxisAlignment.start,
  ),
];

final List<DropdownMenuItem<MainAxisAlignment>> _mainAxisAlignmentItems =
    List.generate(
      _mainAxisAlignments.length,
      (index) {
        final mainAxisAlignment = _mainAxisAlignments[index];

        return DropdownMenuItem(
          value: mainAxisAlignment.mainAxisAlignment,
          child: Text(
            mainAxisAlignment.name,
          ),
        );
      },
    );

/// MainAxisSize
class _MainAxisSizeModel {
  const _MainAxisSizeModel({
    required this.name,
    required this.mainAxisSize,
  });

  /// The [name].
  final String name;

  /// The [mainAxisSize].
  final MainAxisSize mainAxisSize;
}

const _mainAxisSizes = <_MainAxisSizeModel>[
  _MainAxisSizeModel(
    name: 'Max',
    mainAxisSize: MainAxisSize.max,
  ),
  _MainAxisSizeModel(
    name: 'Min',
    mainAxisSize: MainAxisSize.min,
  ),
];

final List<DropdownMenuItem<MainAxisSize>> _mainAxisSizeItems = List.generate(
  _mainAxisSizes.length,
  (index) {
    final mainAxisSize = _mainAxisSizes[index];

    return DropdownMenuItem(
      value: mainAxisSize.mainAxisSize,
      child: Text(
        mainAxisSize.name,
      ),
    );
  },
);

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: RowSample(),
    ),
  );
}

/// Sample demonstrating `RowSample`.
class RowSample extends StatefulWidget {
  /// Creates a [RowSample].
  const RowSample({super.key});

  @override
  State<RowSample> createState() => _RowSampleState();
}

class _RowSampleState extends State<RowSample> {
  MainAxisAlignment _mainAxisAlignment = MainAxisAlignment.center;
  MainAxisSize _mainAxisSize = MainAxisSize.max;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          Row(
            mainAxisAlignment: _mainAxisAlignment,
            mainAxisSize: _mainAxisSize,
            children: _rowItems,
          ),
        ],
      ),
      bottomNavigationBar: SizedBox(
        height: 180,
        child: Column(
          children: <Widget>[
            const Divider(),
            const Text('MainAxisAlignment'),
            DropdownButton<MainAxisAlignment>(
              value: _mainAxisAlignment,
              items: _mainAxisAlignmentItems,
              onChanged: (value) {
                setState(() {
                  _mainAxisAlignment = value!;
                });
              },
            ),
            const SizedBox(height: 20),
            const Text('MainAxisSize'),
            DropdownButton<MainAxisSize>(
              value: _mainAxisSize,
              items: _mainAxisSizeItems,
              onChanged: (value) {
                setState(() {
                  _mainAxisSize = value!;
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}
