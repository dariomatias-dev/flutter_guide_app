import 'package:material_ui/material_ui.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LinearProgressIndicatorSample(),
    ),
  );
}

/// Sample demonstrating `LinearProgressIndicatorSample`.
class LinearProgressIndicatorSample extends StatelessWidget {
  /// Creates a [LinearProgressIndicatorSample].
  const LinearProgressIndicatorSample({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Column(
        children: <Widget>[
          LinearProgressIndicator(),
          Expanded(
            child: LinearProgressSliderWidget(),
          ),
        ],
      ),
    );
  }
}

/// Sample demonstrating `LinearProgressSliderWidget`.
class LinearProgressSliderWidget extends StatefulWidget {
  /// Creates a [LinearProgressSliderWidget].
  const LinearProgressSliderWidget({super.key});

  @override
  State<LinearProgressSliderWidget> createState() =>
      _CircularProgressSliderStateWidget();
}

class _CircularProgressSliderStateWidget
    extends State<LinearProgressSliderWidget> {
  double _value = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        LinearProgressIndicator(
          value: _value,
          backgroundColor: Colors.black.withAlpha(51),
        ),
        Slider(
          value: _value,
          onChanged: (value) {
            setState(() {
              _value = value;
            });
          },
        ),
      ],
    );
  }
}
