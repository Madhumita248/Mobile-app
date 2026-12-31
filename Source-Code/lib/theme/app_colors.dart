import 'package:material_ui/material_ui.dart';

/// Core brand and semantic color palette for GasGuard.
///
/// Built around four primary colors: Navy Blue, Orange, Teal, and White.
abstract final class AppColors {
  // Brand colors
  static const Color navy = Color(0xFF0B1F3A);
  static const Color navyLight = Color(0xFF16355E);
  static const Color navyDark = Color(0xFF071426);

  static const Color teal = Color(0xFF0E9F9A);
  static const Color tealLight = Color(0xFF4FD1C5);
  static const Color tealSoft = Color(0xFFE6F6F5);

  static const Color orange = Color(0xFFF97316);
  static const Color orangeLight = Color(0xFFFDBA74);
  static const Color orangeSoft = Color(0xFFFFF1E6);

  static const Color white = Color(0xFFFFFFFF);

  // Neutral surfaces & borders
  static const Color scaffoldLight = Color(0xFFF4F7FA);
  static const Color borderLight = Color(0xFFDCE5EE);
  static const Color textPrimaryLight = Color(0xFF0B1F3A);
  static const Color textSecondaryLight = Color(0xFF4A5D75);

  static const Color scaffoldDark = Color(0xFF071426);
  static const Color surfaceDark = Color(0xFF0F2442);
  static const Color surfaceVariantDark = Color(0xFF173154);
  static const Color borderDark = Color(0xFF23426B);
  static const Color textPrimaryDark = Color(0xFFF5F8FC);
  static const Color textSecondaryDark = Color(0xFFB4C5DA);

  // Semantic status colors
  static const Color safe = Color(0xFF0E9F9A);
  static const Color warning = Color(0xFFF97316);
  static const Color danger = Color(0xFFDC2626);
  static const Color info = Color(0xFF1D4ED8);
}
