import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:material_ui/material_ui.dart';

const _icons = <FaIconData>[
  FontAwesomeIcons.camera,
  FontAwesomeIcons.user,
  FontAwesomeIcons.star,
  FontAwesomeIcons.music,
  FontAwesomeIcons.clock,
];

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: FontAwesomeFlutterSample(),
    ),
  );
}

/// Sample demonstrating `FontAwesomeFlutterSample`.
class FontAwesomeFlutterSample extends StatelessWidget {
  /// Creates a [FontAwesomeFlutterSample].
  const FontAwesomeFlutterSample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Wrap(
          spacing: 20,
          direction: Axis.vertical,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: List.generate(_icons.length, (index) {
            return FaIcon(
              _icons[index],
            );
          }),
        ),
      ),
    );
  }
}
