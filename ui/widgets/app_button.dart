import 'package:flutter/material.dart';
import 'package:quizapp/ui/theme/theme.dart';

class AppButton extends StatelessWidget {
  const AppButton(
    this.label, {
    super.key,
    required this.onTap,
    this.icon,
    this.width,
    this.height,
  });

  final IconData? icon;
  final String label;
  final void Function() onTap;
  final double? width;
  final double? height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          padding: AppButtonStyles.defaultPadding,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppButtonStyles.defaultBorderRadius),
          ),
        ),
        child: Text(
          label,
          style: AppButtonStyles.defaultTextStyle,
        ),
      ),
    );
  }
}
