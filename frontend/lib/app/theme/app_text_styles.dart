import 'package:flutter/material.dart';

class AppTextStyles {
  static TextStyle get heading1 => const TextStyle(
        fontSize: 32,
        fontWeight: FontWeight.bold,
        letterSpacing: -0.5,
      );

  static TextStyle get heading2 => const TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.bold,
        letterSpacing: -0.5,
      );

  static TextStyle get heading3 => const TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w600,
      );

  static TextStyle get body1 => const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.normal,
      );

  static TextStyle get body2 => const TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.normal,
      );

  // Legacy aliases for backward compatibility
  static TextStyle get h1 => heading1;
  static TextStyle get h2 => heading2;
  static TextStyle get h3 => heading3;
  static TextStyle get body => body1;
  static TextStyle get bodyBold => const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
      );
  static TextStyle get caption => body2;
  static TextStyle get small => const TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.normal,
      );
}

