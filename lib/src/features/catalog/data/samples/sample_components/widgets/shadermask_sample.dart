import 'package:material_ui/material_ui.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ShaderMaskSample(),
    ),
  );
}

/// Sample demonstrating `ShaderMaskSample`.
class ShaderMaskSample extends StatelessWidget {
  /// Creates a [ShaderMaskSample].
  const ShaderMaskSample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ShaderMask(
          // Keeps the shape of the child and paints it with the shader.
          blendMode: BlendMode.srcIn,
          shaderCallback: (bounds) {
            return const LinearGradient(
              colors: <Color>[
                Colors.purple,
                Colors.blue,
                Colors.teal,
              ],
            ).createShader(bounds);
          },
          child: const Text(
            'Flutter',
            style: TextStyle(
              fontSize: 72,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
