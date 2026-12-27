import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CustomPaintSample(),
    ),
  );
}

/// Sample demonstrating `CustomPaintSample`.
class CustomPaintSample extends StatelessWidget {
  /// Creates a [CustomPaintSample].
  const CustomPaintSample({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: CustomPaint(
          size: Size(220, 220),
          painter: _SmileyPainter(),
        ),
      ),
    );
  }
}

class _SmileyPainter extends CustomPainter {
  const _SmileyPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = size.shortestSide / 2;

    final fill = Paint()..color = Colors.amber;
    final eyes = Paint()..color = Colors.black;
    final smile = Paint()
      ..color = Colors.black
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeWidth = 8;

    canvas
      ..drawCircle(center, radius, fill)
      ..drawCircle(center.translate(-radius / 3, -radius / 4), 12, eyes)
      ..drawCircle(center.translate(radius / 3, -radius / 4), 12, eyes)
      ..drawArc(
        Rect.fromCircle(center: center, radius: radius * 0.6),
        math.pi * 0.15,
        math.pi * 0.7,
        false,
        smile,
      );
  }

  @override
  bool shouldRepaint(_SmileyPainter oldDelegate) => false;
}
