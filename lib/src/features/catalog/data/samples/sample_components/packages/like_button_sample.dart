import 'package:like_button/like_button.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LikeButtonSample(),
    ),
  );
}

/// Sample demonstrating `LikeButtonSample`.
class LikeButtonSample extends StatelessWidget {
  /// Creates a [LikeButtonSample].
  const LikeButtonSample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: LikeButton(
          likeBuilder: (isLiked) {
            return Icon(
              Icons.thumb_up,
              color: isLiked ? Colors.blue : Colors.grey,
            );
          },
        ),
      ),
    );
  }
}
