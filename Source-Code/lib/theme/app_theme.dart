import 'package:material_ui/material_ui.dart';

import '../core/constants/app_constants.dart';
import 'app_colors.dart';

/// Material 3 light and dark theme definitions for GasGuard.
///
/// Palette: Navy Blue (primary), Teal (secondary), Orange (accent/action),
/// and White (clean surfaces & contrast).
abstract final class AppTheme {
  static const Color safeColor = AppColors.safe;
  static const Color warningColor = AppColors.warning;
  static const Color dangerColor = AppColors.danger;

  static final ColorScheme _lightColorScheme = ColorScheme(
    brightness: Brightness.light,
    primary: AppColors.navy,
    onPrimary: AppColors.white,
    primaryContainer: const Color(0xFFD6E2F2),
    onPrimaryContainer: AppColors.navyDark,
    secondary: AppColors.teal,
    onSecondary: AppColors.white,
    secondaryContainer: AppColors.tealSoft,
    onSecondaryContainer: const Color(0xFF064E4B),
    tertiary: AppColors.orange,
    onTertiary: AppColors.white,
    tertiaryContainer: AppColors.orangeSoft,
    onTertiaryContainer: const Color(0xFF7C2D12),
    error: AppColors.danger,
    onError: AppColors.white,
    surface: AppColors.white,
    onSurface: AppColors.textPrimaryLight,
    surfaceContainerHighest: const Color(0xFFEAF0F6),
    onSurfaceVariant: AppColors.textSecondaryLight,
    outline: AppColors.borderLight,
    outlineVariant: const Color(0xFFE6EDF4),
  );

  static final ColorScheme _darkColorScheme = ColorScheme(
    brightness: Brightness.dark,
    primary: AppColors.tealLight,
    onPrimary: AppColors.navyDark,
    primaryContainer: AppColors.navyLight,
    onPrimaryContainer: AppColors.white,
    secondary: AppColors.teal,
    onSecondary: AppColors.white,
    secondaryContainer: const Color(0xFF0B3D3B),
    onSecondaryContainer: AppColors.tealLight,
    tertiary: AppColors.orangeLight,
    onTertiary: AppColors.navyDark,
    tertiaryContainer: const Color(0xFF5A2A09),
    onTertiaryContainer: AppColors.orangeSoft,
    error: const Color(0xFFF87171),
    onError: AppColors.navyDark,
    surface: AppColors.surfaceDark,
    onSurface: AppColors.textPrimaryDark,
    surfaceContainerHighest: AppColors.surfaceVariantDark,
    onSurfaceVariant: AppColors.textSecondaryDark,
    outline: AppColors.borderDark,
    outlineVariant: const Color(0xFF1A3559),
  );

  static ThemeData get light => _buildTheme(
        colorScheme: _lightColorScheme,
        scaffoldBackground: AppColors.scaffoldLight,
        appBarBackground: AppColors.navy,
        appBarForeground: AppColors.white,
        cardColor: AppColors.white,
        borderColor: AppColors.borderLight,
        navBackground: AppColors.white,
        navIndicator: AppColors.tealSoft,
        navSelected: AppColors.navy,
        navUnselected: AppColors.textSecondaryLight,
        chipBackground: AppColors.white,
      );

  static ThemeData get dark => _buildTheme(
        colorScheme: _darkColorScheme,
        scaffoldBackground: AppColors.scaffoldDark,
        appBarBackground: AppColors.navyDark,
        appBarForeground: AppColors.white,
        cardColor: AppColors.surfaceDark,
        borderColor: AppColors.borderDark,
        navBackground: AppColors.navyDark,
        navIndicator: AppColors.teal.withValues(alpha: 0.24),
        navSelected: AppColors.tealLight,
        navUnselected: AppColors.textSecondaryDark,
        chipBackground: AppColors.surfaceDark,
      );

  static ThemeData _buildTheme({
    required ColorScheme colorScheme,
    required Color scaffoldBackground,
    required Color appBarBackground,
    required Color appBarForeground,
    required Color cardColor,
    required Color borderColor,
    required Color navBackground,
    required Color navIndicator,
    required Color navSelected,
    required Color navUnselected,
    required Color chipBackground,
  }) {
    final isDark = colorScheme.brightness == Brightness.dark;
    final primaryText = isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight;
    final secondaryText = isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight;

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: scaffoldBackground,
      appBarTheme: AppBarTheme(
        backgroundColor: appBarBackground,
        foregroundColor: appBarForeground,
        elevation: 0,
        scrolledUnderElevation: 2,
        centerTitle: false,
        titleTextStyle: TextStyle(
          color: appBarForeground,
          fontSize: 20,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.2,
        ),
        iconTheme: IconThemeData(color: appBarForeground),
      ),
      cardTheme: CardThemeData(
        color: cardColor,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: const BorderRadius.all(
            Radius.circular(AppConstants.radiusLg),
          ),
          side: BorderSide(color: borderColor),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: navBackground,
        indicatorColor: navIndicator,
        elevation: 0,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final color = states.contains(WidgetState.selected) ? navSelected : navUnselected;
          return IconThemeData(color: color);
        }),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return TextStyle(
            color: selected ? navSelected : navUnselected,
            fontSize: 12,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
          );
        }),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.orange,
          foregroundColor: AppColors.white,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          textStyle: const TextStyle(fontWeight: FontWeight.w600),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppConstants.radiusMd),
          ),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: isDark ? AppColors.teal : AppColors.navy,
          foregroundColor: AppColors.white,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          textStyle: const TextStyle(fontWeight: FontWeight.w600),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppConstants.radiusMd),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: isDark ? AppColors.tealLight : AppColors.navy,
          side: BorderSide(color: isDark ? AppColors.tealLight : AppColors.teal, width: 1.4),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          textStyle: const TextStyle(fontWeight: FontWeight.w600),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppConstants.radiusMd),
          ),
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: AppColors.orange,
        foregroundColor: AppColors.white,
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppConstants.radiusMd),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: chipBackground,
        side: BorderSide(color: borderColor),
        selectedColor: isDark ? AppColors.teal.withValues(alpha: 0.25) : AppColors.tealSoft,
        labelStyle: TextStyle(color: primaryText, fontWeight: FontWeight.w600),
        iconTheme: IconThemeData(color: isDark ? AppColors.tealLight : AppColors.teal, size: 18),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppConstants.radiusSm),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: cardColor,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppConstants.radiusMd),
          borderSide: BorderSide(color: borderColor),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppConstants.radiusMd),
          borderSide: BorderSide(color: borderColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppConstants.radiusMd),
          borderSide: BorderSide(color: isDark ? AppColors.tealLight : AppColors.teal, width: 1.8),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppConstants.radiusMd),
          borderSide: const BorderSide(color: AppColors.danger),
        ),
      ),
      segmentedButtonTheme: SegmentedButtonThemeData(
        style: ButtonStyle(
          backgroundColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return isDark ? AppColors.teal : AppColors.navy;
            }
            return cardColor;
          }),
          foregroundColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return AppColors.white;
            }
            return primaryText;
          }),
          side: WidgetStatePropertyAll(BorderSide(color: borderColor)),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: isDark ? AppColors.navyLight : AppColors.navy,
        contentTextStyle: const TextStyle(color: AppColors.white),
        actionTextColor: AppColors.orangeLight,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppConstants.radiusSm),
        ),
      ),
      dividerTheme: DividerThemeData(
        color: borderColor,
        thickness: 1,
        space: 1,
      ),
      listTileTheme: ListTileThemeData(
        iconColor: isDark ? AppColors.tealLight : AppColors.teal,
        textColor: primaryText,
      ),
      textTheme: TextTheme(
        headlineLarge: TextStyle(color: primaryText, fontWeight: FontWeight.w800, letterSpacing: -0.5),
        headlineMedium: TextStyle(color: primaryText, fontWeight: FontWeight.w700, letterSpacing: -0.3),
        titleLarge: TextStyle(color: primaryText, fontWeight: FontWeight.w700),
        titleMedium: TextStyle(color: primaryText, fontWeight: FontWeight.w600),
        bodyLarge: TextStyle(color: primaryText),
        bodyMedium: TextStyle(color: secondaryText),
        labelLarge: TextStyle(color: primaryText, fontWeight: FontWeight.w600),
      ),
    );
  }
}
