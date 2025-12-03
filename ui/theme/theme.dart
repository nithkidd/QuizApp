import 'package:flutter/material.dart';

class AppColors {
  static final Color primary = Color(0xff0E67E8);
}

class AppButtonStyles {
  static BoxDecoration get defaultDecoration => BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            offset: Offset(0, 4),
          ),
        ],
      );

  static const EdgeInsets defaultPadding = EdgeInsets.symmetric(
    vertical: 20.0,
    horizontal: 24.0,
  );

  static const double defaultBorderRadius = 16;

  static TextStyle get defaultTextStyle => TextStyle(
        fontSize: 18,
        color: Colors.grey[600],
        fontWeight: FontWeight.w500,
      );
}