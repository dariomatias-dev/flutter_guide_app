import 'package:material_ui/material_ui.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: OnboardingScreenSample(),
    ),
  );
}

const _pages = <({IconData icon, Color color, String title, String text})>[
  (
    icon: Icons.explore,
    color: Color(0xFF6750A4),
    title: 'Find new places',
    text: 'Browse trails, beaches and cafes picked by people who live there.',
  ),
  (
    icon: Icons.event_available,
    color: Color(0xFF00695C),
    title: 'Plan in minutes',
    text: 'Drop places on a calendar and get the best route for each day.',
  ),
  (
    icon: Icons.group,
    color: Color(0xFFB3541E),
    title: 'Travel together',
    text: 'Share the plan and let everyone vote on what comes next.',
  ),
];

/// Sample demonstrating `OnboardingScreenSample`.
class OnboardingScreenSample extends StatefulWidget {
  /// Creates an [OnboardingScreenSample].
  const OnboardingScreenSample({super.key});

  @override
  State<OnboardingScreenSample> createState() => _OnboardingScreenSampleState();
}

class _OnboardingScreenSampleState extends State<OnboardingScreenSample> {
  final _controller = PageController();
  int _index = 0;

  @override
  void dispose() {
    _controller.dispose();

    super.dispose();
  }

  void _goTo(int index) {
    _controller.animateToPage(
      index,
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
    );
  }

  void _finish() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Onboarding finished')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isLast = _index == _pages.length - 1;

    return Scaffold(
      body: AnimatedContainer(
        duration: const Duration(milliseconds: 400),
        color: _pages[_index].color,
        child: SafeArea(
          child: Column(
            children: <Widget>[
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: isLast ? null : () => _goTo(_pages.length - 1),
                  style: TextButton.styleFrom(
                    foregroundColor: Colors.white,
                    disabledForegroundColor: Colors.transparent,
                  ),
                  child: const Text('Skip'),
                ),
              ),
              Expanded(
                child: PageView.builder(
                  controller: _controller,
                  onPageChanged: (index) => setState(() => _index = index),
                  itemCount: _pages.length,
                  itemBuilder: (context, index) {
                    final page = _pages[index];

                    return OnboardingPage(
                      icon: page.icon,
                      title: page.title,
                      text: page.text,
                    );
                  },
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  for (var i = 0; i < _pages.length; i++)
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      width: i == _index ? 28 : 8,
                      height: 8,
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(
                          alpha: i == _index ? 1 : 0.4,
                        ),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.all(24),
                child: SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: FilledButton(
                    onPressed: isLast ? _finish : () => _goTo(_index + 1),
                    style: FilledButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: _pages[_index].color,
                    ),
                    child: Text(isLast ? 'Get started' : 'Next'),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// One step: a picture, a title and a short text.
class OnboardingPage extends StatelessWidget {
  /// Creates an [OnboardingPage].
  const OnboardingPage({
    required this.icon,
    required this.title,
    required this.text,
    super.key,
  });

  /// Picture of the step.
  final IconData icon;

  /// Main idea of the step.
  final String title;

  /// One sentence about it.
  final String text;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          children: <Widget>[
            Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.15),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: 96, color: Colors.white),
            ),
            const SizedBox(height: 40),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              text,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.white, fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
