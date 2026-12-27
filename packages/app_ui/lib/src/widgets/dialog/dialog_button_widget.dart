import 'package:app_ui/src/tokens/app_radius.dart';
import 'package:material_ui/material_ui.dart';

/// A rounded button used inside a dialog.
class DialogButtonWidget extends StatelessWidget {
  /// Creates a [DialogButtonWidget].
  const DialogButtonWidget({
    required this.onTap,
    required this.text,
    super.key,
    this.textColor,
    this.backgroundColor,
  });

  /// Called when the button is tapped.
  final VoidCallback onTap;

  /// Button label.
  final String text;

  /// Optional text color.
  final Color? textColor;

  /// Optional background color.
  final Color? backgroundColor;

  /// Corner radius of the button.
  BorderRadius get borderRadius => BorderRadius.circular(AppRadius.extraLarge);

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final buttonColor = backgroundColor ?? colorScheme.primaryContainer;
    final overlay = colorScheme.onPrimaryContainer.withAlpha(20);

    return SizedBox(
      height: 48,
      child: InkWell(
        onTap: onTap,
        borderRadius: borderRadius,
        overlayColor: WidgetStatePropertyAll(overlay),
        hoverColor: overlay,
        child: Ink(
          decoration: BoxDecoration(
            color: buttonColor,
            borderRadius: borderRadius,
          ),
          child: Center(
            child: Text(
              text,
              style:
                  Theme.of(
                    context,
                  ).textTheme.labelLarge?.copyWith(
                    color: textColor ?? colorScheme.onPrimaryContainer,
                  ),
            ),
          ),
        ),
      ),
    );
  }
}
