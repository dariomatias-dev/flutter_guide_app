import 'package:material_ui/material_ui.dart';

/// Circular back button that pops the current route.
class BackButtonWidget extends StatelessWidget {
  /// Creates a [BackButtonWidget].
  const BackButtonWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.pop(context);
      },
      child: Tooltip(
        message: MaterialLocalizations.of(context).backButtonTooltip,
        child: Container(
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
          ),
          child: Icon(
            Icons.arrow_back_rounded,
            color: Theme.of(context).colorScheme.onSurface,
            size: 24,
          ),
        ),
      ),
    );
  }
}
