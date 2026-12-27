import 'package:animations/animations.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: AnimationsSample(),
    ),
  );
}

/// Sample demonstrating `AnimationsSample`.
class AnimationsSample extends StatefulWidget {
  /// Creates a [AnimationsSample].
  const AnimationsSample({super.key});

  @override
  State<AnimationsSample> createState() => _AnimationsSampleState();
}

class _AnimationsSampleState extends State<AnimationsSample> {
  int _page = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              const Text('OpenContainer'),
              const SizedBox(height: 8),
              OpenContainer(
                closedColor: Theme.of(context).cardColor,
                openColor: Theme.of(context).scaffoldBackgroundColor,
                closedBuilder: (context, openContainer) {
                  return const ListTile(
                    leading: Icon(Icons.open_in_full),
                    title: Text('Tap to expand'),
                  );
                },
                openBuilder: (context, closeContainer) {
                  return Scaffold(
                    appBar: AppBar(
                      title: const Text('Details'),
                    ),
                    body: const Center(
                      child: Text('The card became this screen.'),
                    ),
                  );
                },
              ),
              const SizedBox(height: 32),
              const Text('SharedAxisTransition'),
              const SizedBox(height: 8),
              Expanded(
                child: PageTransitionSwitcher(
                  duration: const Duration(milliseconds: 500),
                  transitionBuilder: (child, animation, secondaryAnimation) {
                    return SharedAxisTransition(
                      animation: animation,
                      secondaryAnimation: secondaryAnimation,
                      transitionType: SharedAxisTransitionType.horizontal,
                      child: child,
                    );
                  },
                  child: Container(
                    // A new key is what tells the switcher to animate.
                    key: ValueKey<int>(_page),
                    color: Colors.primaries[_page % Colors.primaries.length],
                    alignment: Alignment.center,
                    child: Text(
                      'Page ${_page + 1}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 32,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    _page++;
                  });
                },
                child: const Text('Next page'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
