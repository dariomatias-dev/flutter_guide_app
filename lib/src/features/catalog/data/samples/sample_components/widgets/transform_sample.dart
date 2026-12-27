import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: TransformSample(),
    ),
  );
}

/// Sample demonstrating `TransformSample`.
class TransformSample extends StatelessWidget {
  /// Creates a [TransformSample].
  const TransformSample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SizedBox(
          width: 260,
          child: Wrap(
            spacing: 48,
            runSpacing: 48,
            alignment: WrapAlignment.center,
            children: <Widget>[
              Transform.rotate(
                angle: math.pi / 6,
                child: const _Box(label: 'rotate'),
              ),
              Transform.scale(
                scale: 1.3,
                child: const _Box(label: 'scale'),
              ),
              Transform.translate(
                offset: const Offset(12, 24),
                child: const _Box(label: 'translate'),
              ),
              Transform.flip(
                flipX: true,
                child: const _Box(label: 'flip'),
              ),
              Transform(
                alignment: Alignment.center,
                transform: Matrix4.skewX(0.3),
                child: const _Box(label: 'skew'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Box extends StatelessWidget {
  const _Box({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 88,
      height: 88,
      color: Colors.blue,
      alignment: Alignment.center,
      child: Text(
        label,
        style: const TextStyle(color: Colors.white),
      ),
    );
  }
}
