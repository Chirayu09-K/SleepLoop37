import 'package:material_ui/material_ui.dart';

import '../theme/theme_data.dart';

/// A reusable custom button widget with optional background color.
class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final Color? backgroundColor;

  const CustomButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: ElevatedButton(
        onPressed: onPressed,
        style: backgroundColor == null
            ? null
            : ElevatedButton.styleFrom(backgroundColor: backgroundColor),
        child: Text(
          text,
          style: AppTheme.buttonTextStyle,
        ),
      ),
    );
  }
}
