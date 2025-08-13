import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// A class that contains all theme configurations for the mobile puzzle gaming application.
class AppTheme {
  AppTheme._();

  // Vibrant Logic Palette - High-contrast colors optimized for mobile gaming
  static const Color primaryBlue = Color(0xFF4A90E2);
  static const Color accentOrange = Color(0xFFF5A623);
  static const Color alertRed = Color(0xFFD0021B);
  static const Color successGreen = Color(0xFF7ED321);
  static const Color deepNavy = Color(0xFF1A237E);
  static const Color neutralGray = Color(0xFFF8F9FA);
  static const Color textCharcoal = Color(0xFF2C3E50);
  static const Color subtleSilver = Color(0xFFE9ECEF);
  static const Color warmWhite = Color(0xFFFFFFFF);
  static const Color mutedPurple = Color(0xFF6C757D);

  // Dark theme variants
  static const Color primaryBlueDark = Color(0xFF6BA3F0);
  static const Color accentOrangeDark = Color(0xFFF7B955);
  static const Color alertRedDark = Color(0xFFE74C3C);
  static const Color successGreenDark = Color(0xFF58D68D);
  static const Color deepNavyDark = Color(0xFF3949AB);
  static const Color neutralGrayDark = Color(0xFF1E1E1E);
  static const Color textCharcoalDark = Color(0xFFECF0F1);
  static const Color subtleSilverDark = Color(0xFF424242);
  static const Color warmWhiteDark = Color(0xFF121212);
  static const Color mutedPurpleDark = Color(0xFFBDC3C7);

  // Shadow and elevation colors
  static const Color shadowLight = Color(0x1A000000);
  static const Color shadowDark = Color(0x1AFFFFFF);

  // Text emphasis colors for accessibility
  static const Color textHighEmphasisLight = Color(0xDE2C3E50); // 87% opacity
  static const Color textMediumEmphasisLight = Color(0x996C757D); // 60% opacity
  static const Color textDisabledLight = Color(0x61E9ECEF); // 38% opacity

  static const Color textHighEmphasisDark = Color(0xDEECF0F1); // 87% opacity
  static const Color textMediumEmphasisDark = Color(0x99BDC3C7); // 60% opacity
  static const Color textDisabledDark = Color(0x61424242); // 38% opacity

  /// Light theme optimized for mobile puzzle gaming
  static ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    colorScheme: ColorScheme(
      brightness: Brightness.light,
      primary: primaryBlue,
      onPrimary: warmWhite,
      primaryContainer: primaryBlue.withValues(alpha: 0.1),
      onPrimaryContainer: deepNavy,
      secondary: accentOrange,
      onSecondary: warmWhite,
      secondaryContainer: accentOrange.withValues(alpha: 0.1),
      onSecondaryContainer: textCharcoal,
      tertiary: successGreen,
      onTertiary: warmWhite,
      tertiaryContainer: successGreen.withValues(alpha: 0.1),
      onTertiaryContainer: textCharcoal,
      error: alertRed,
      onError: warmWhite,
      surface: warmWhite,
      onSurface: textCharcoal,
      onSurfaceVariant: mutedPurple,
      outline: subtleSilver,
      outlineVariant: subtleSilver.withValues(alpha: 0.5),
      shadow: shadowLight,
      scrim: shadowLight,
      inverseSurface: textCharcoal,
      onInverseSurface: warmWhite,
      inversePrimary: primaryBlueDark,
    ),
    scaffoldBackgroundColor: neutralGray,
    cardColor: warmWhite,
    dividerColor: subtleSilver,

    // AppBar theme for game headers and navigation
    appBarTheme: AppBarTheme(
      backgroundColor: warmWhite,
      foregroundColor: textCharcoal,
      elevation: 2.0,
      shadowColor: shadowLight,
      surfaceTintColor: Colors.transparent,
      titleTextStyle: GoogleFonts.poppins(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: textCharcoal,
      ),
      iconTheme: const IconThemeData(
        color: textCharcoal,
        size: 24,
      ),
      actionsIconTheme: const IconThemeData(
        color: textCharcoal,
        size: 24,
      ),
    ),

    // Card theme for game elements and containers
    cardTheme: CardTheme(
      color: warmWhite,
      elevation: 4.0,
      shadowColor: shadowLight,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.0),
      ),
      margin: const EdgeInsets.all(8.0),
    ),

    // Bottom navigation for main game navigation
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: warmWhite,
      selectedItemColor: primaryBlue,
      unselectedItemColor: mutedPurple,
      elevation: 8.0,
      type: BottomNavigationBarType.fixed,
      selectedLabelStyle: GoogleFonts.inter(
        fontSize: 12,
        fontWeight: FontWeight.w500,
      ),
      unselectedLabelStyle: GoogleFonts.inter(
        fontSize: 12,
        fontWeight: FontWeight.w400,
      ),
    ),

    // Floating action button for primary game actions
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: accentOrange,
      foregroundColor: warmWhite,
      elevation: 6.0,
      shape: CircleBorder(),
    ),

    // Button themes optimized for touch interaction
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        foregroundColor: warmWhite,
        backgroundColor: primaryBlue,
        elevation: 4.0,
        shadowColor: shadowLight,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.0),
        ),
        textStyle: GoogleFonts.inter(
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
      ),
    ),

    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: primaryBlue,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        side: const BorderSide(color: primaryBlue, width: 1.5),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.0),
        ),
        textStyle: GoogleFonts.inter(
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
      ),
    ),

    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: primaryBlue,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.0),
        ),
        textStyle: GoogleFonts.inter(
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
      ),
    ),

    // Typography system for mobile puzzle gaming
    textTheme: _buildTextTheme(isLight: true),

    // Input decoration for game settings and forms
    inputDecorationTheme: InputDecorationTheme(
      fillColor: warmWhite,
      filled: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.0),
        borderSide: const BorderSide(color: subtleSilver, width: 1.0),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.0),
        borderSide: const BorderSide(color: subtleSilver, width: 1.0),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.0),
        borderSide: const BorderSide(color: primaryBlue, width: 2.0),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.0),
        borderSide: const BorderSide(color: alertRed, width: 1.0),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.0),
        borderSide: const BorderSide(color: alertRed, width: 2.0),
      ),
      labelStyle: GoogleFonts.inter(
        color: mutedPurple,
        fontSize: 16,
        fontWeight: FontWeight.w400,
      ),
      hintStyle: GoogleFonts.inter(
        color: textDisabledLight,
        fontSize: 16,
        fontWeight: FontWeight.w400,
      ),
    ),

    // Interactive elements for game controls
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return primaryBlue;
        }
        return subtleSilver;
      }),
      trackColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return primaryBlue.withValues(alpha: 0.3);
        }
        return subtleSilver.withValues(alpha: 0.5);
      }),
    ),

    checkboxTheme: CheckboxThemeData(
      fillColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return primaryBlue;
        }
        return Colors.transparent;
      }),
      checkColor: WidgetStateProperty.all(warmWhite),
      side: const BorderSide(color: subtleSilver, width: 2.0),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(4.0),
      ),
    ),

    radioTheme: RadioThemeData(
      fillColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return primaryBlue;
        }
        return subtleSilver;
      }),
    ),

    // Progress indicators for game loading and completion
    progressIndicatorTheme: const ProgressIndicatorThemeData(
      color: primaryBlue,
      linearTrackColor: subtleSilver,
      circularTrackColor: subtleSilver,
    ),

    sliderTheme: SliderThemeData(
      activeTrackColor: primaryBlue,
      thumbColor: primaryBlue,
      overlayColor: primaryBlue.withValues(alpha: 0.2),
      inactiveTrackColor: subtleSilver,
      trackHeight: 4.0,
    ),

    // Tab bar theme for level categories
    tabBarTheme: TabBarTheme(
      labelColor: primaryBlue,
      unselectedLabelColor: mutedPurple,
      indicatorColor: primaryBlue,
      indicatorSize: TabBarIndicatorSize.tab,
      labelStyle: GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w500,
      ),
      unselectedLabelStyle: GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w400,
      ),
    ),

    // Tooltip theme for game hints
    tooltipTheme: TooltipThemeData(
      decoration: BoxDecoration(
        color: textCharcoal.withValues(alpha: 0.9),
        borderRadius: BorderRadius.circular(8.0),
      ),
      textStyle: GoogleFonts.inter(
        color: warmWhite,
        fontSize: 14,
        fontWeight: FontWeight.w400,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    ),

    // Snackbar theme for game feedback
    snackBarTheme: SnackBarThemeData(
      backgroundColor: textCharcoal,
      contentTextStyle: GoogleFonts.inter(
        color: warmWhite,
        fontSize: 14,
        fontWeight: FontWeight.w400,
      ),
      actionTextColor: accentOrange,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8.0),
      ),
      elevation: 6.0,
    ),

    // Dialog theme for game modals
    dialogTheme: DialogTheme(
      backgroundColor: warmWhite,
      elevation: 8.0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.0),
      ),
      titleTextStyle: GoogleFonts.poppins(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: textCharcoal,
      ),
      contentTextStyle: GoogleFonts.inter(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        color: textCharcoal,
      ),
    ),

    // Bottom sheet theme for game controls
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: warmWhite,
      elevation: 8.0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(16.0),
        ),
      ),
    ),
  );

  /// Dark theme optimized for mobile puzzle gaming
  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    colorScheme: ColorScheme(
      brightness: Brightness.dark,
      primary: primaryBlueDark,
      onPrimary: warmWhiteDark,
      primaryContainer: primaryBlueDark.withValues(alpha: 0.2),
      onPrimaryContainer: textCharcoalDark,
      secondary: accentOrangeDark,
      onSecondary: warmWhiteDark,
      secondaryContainer: accentOrangeDark.withValues(alpha: 0.2),
      onSecondaryContainer: textCharcoalDark,
      tertiary: successGreenDark,
      onTertiary: warmWhiteDark,
      tertiaryContainer: successGreenDark.withValues(alpha: 0.2),
      onTertiaryContainer: textCharcoalDark,
      error: alertRedDark,
      onError: warmWhiteDark,
      surface: neutralGrayDark,
      onSurface: textCharcoalDark,
      onSurfaceVariant: mutedPurpleDark,
      outline: subtleSilverDark,
      outlineVariant: subtleSilverDark.withValues(alpha: 0.5),
      shadow: shadowDark,
      scrim: shadowDark,
      inverseSurface: textCharcoalDark,
      onInverseSurface: warmWhiteDark,
      inversePrimary: primaryBlue,
    ),
    scaffoldBackgroundColor: warmWhiteDark,
    cardColor: neutralGrayDark,
    dividerColor: subtleSilverDark,

    // AppBar theme for game headers and navigation
    appBarTheme: AppBarTheme(
      backgroundColor: neutralGrayDark,
      foregroundColor: textCharcoalDark,
      elevation: 2.0,
      shadowColor: shadowDark,
      surfaceTintColor: Colors.transparent,
      titleTextStyle: GoogleFonts.poppins(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: textCharcoalDark,
      ),
      iconTheme: const IconThemeData(
        color: textCharcoalDark,
        size: 24,
      ),
      actionsIconTheme: const IconThemeData(
        color: textCharcoalDark,
        size: 24,
      ),
    ),

    // Card theme for game elements and containers
    cardTheme: CardTheme(
      color: neutralGrayDark,
      elevation: 4.0,
      shadowColor: shadowDark,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.0),
      ),
      margin: const EdgeInsets.all(8.0),
    ),

    // Bottom navigation for main game navigation
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: neutralGrayDark,
      selectedItemColor: primaryBlueDark,
      unselectedItemColor: mutedPurpleDark,
      elevation: 8.0,
      type: BottomNavigationBarType.fixed,
      selectedLabelStyle: GoogleFonts.inter(
        fontSize: 12,
        fontWeight: FontWeight.w500,
      ),
      unselectedLabelStyle: GoogleFonts.inter(
        fontSize: 12,
        fontWeight: FontWeight.w400,
      ),
    ),

    // Floating action button for primary game actions
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: accentOrangeDark,
      foregroundColor: warmWhiteDark,
      elevation: 6.0,
      shape: CircleBorder(),
    ),

    // Button themes optimized for touch interaction
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        foregroundColor: warmWhiteDark,
        backgroundColor: primaryBlueDark,
        elevation: 4.0,
        shadowColor: shadowDark,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.0),
        ),
        textStyle: GoogleFonts.inter(
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
      ),
    ),

    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: primaryBlueDark,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        side: const BorderSide(color: primaryBlueDark, width: 1.5),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.0),
        ),
        textStyle: GoogleFonts.inter(
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
      ),
    ),

    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: primaryBlueDark,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.0),
        ),
        textStyle: GoogleFonts.inter(
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
      ),
    ),

    // Typography system for mobile puzzle gaming
    textTheme: _buildTextTheme(isLight: false),

    // Input decoration for game settings and forms
    inputDecorationTheme: InputDecorationTheme(
      fillColor: neutralGrayDark,
      filled: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.0),
        borderSide: const BorderSide(color: subtleSilverDark, width: 1.0),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.0),
        borderSide: const BorderSide(color: subtleSilverDark, width: 1.0),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.0),
        borderSide: const BorderSide(color: primaryBlueDark, width: 2.0),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.0),
        borderSide: const BorderSide(color: alertRedDark, width: 1.0),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.0),
        borderSide: const BorderSide(color: alertRedDark, width: 2.0),
      ),
      labelStyle: GoogleFonts.inter(
        color: mutedPurpleDark,
        fontSize: 16,
        fontWeight: FontWeight.w400,
      ),
      hintStyle: GoogleFonts.inter(
        color: textDisabledDark,
        fontSize: 16,
        fontWeight: FontWeight.w400,
      ),
    ),

    // Interactive elements for game controls
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return primaryBlueDark;
        }
        return subtleSilverDark;
      }),
      trackColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return primaryBlueDark.withValues(alpha: 0.3);
        }
        return subtleSilverDark.withValues(alpha: 0.5);
      }),
    ),

    checkboxTheme: CheckboxThemeData(
      fillColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return primaryBlueDark;
        }
        return Colors.transparent;
      }),
      checkColor: WidgetStateProperty.all(warmWhiteDark),
      side: const BorderSide(color: subtleSilverDark, width: 2.0),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(4.0),
      ),
    ),

    radioTheme: RadioThemeData(
      fillColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return primaryBlueDark;
        }
        return subtleSilverDark;
      }),
    ),

    // Progress indicators for game loading and completion
    progressIndicatorTheme: const ProgressIndicatorThemeData(
      color: primaryBlueDark,
      linearTrackColor: subtleSilverDark,
      circularTrackColor: subtleSilverDark,
    ),

    sliderTheme: SliderThemeData(
      activeTrackColor: primaryBlueDark,
      thumbColor: primaryBlueDark,
      overlayColor: primaryBlueDark.withValues(alpha: 0.2),
      inactiveTrackColor: subtleSilverDark,
      trackHeight: 4.0,
    ),

    // Tab bar theme for level categories
    tabBarTheme: TabBarTheme(
      labelColor: primaryBlueDark,
      unselectedLabelColor: mutedPurpleDark,
      indicatorColor: primaryBlueDark,
      indicatorSize: TabBarIndicatorSize.tab,
      labelStyle: GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w500,
      ),
      unselectedLabelStyle: GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w400,
      ),
    ),

    // Tooltip theme for game hints
    tooltipTheme: TooltipThemeData(
      decoration: BoxDecoration(
        color: textCharcoalDark.withValues(alpha: 0.9),
        borderRadius: BorderRadius.circular(8.0),
      ),
      textStyle: GoogleFonts.inter(
        color: warmWhiteDark,
        fontSize: 14,
        fontWeight: FontWeight.w400,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    ),

    // Snackbar theme for game feedback
    snackBarTheme: SnackBarThemeData(
      backgroundColor: textCharcoalDark,
      contentTextStyle: GoogleFonts.inter(
        color: warmWhiteDark,
        fontSize: 14,
        fontWeight: FontWeight.w400,
      ),
      actionTextColor: accentOrangeDark,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8.0),
      ),
      elevation: 6.0,
    ),

    // Dialog theme for game modals
    dialogTheme: DialogTheme(
      backgroundColor: neutralGrayDark,
      elevation: 8.0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.0),
      ),
      titleTextStyle: GoogleFonts.poppins(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: textCharcoalDark,
      ),
      contentTextStyle: GoogleFonts.inter(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        color: textCharcoalDark,
      ),
    ),

    // Bottom sheet theme for game controls
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: neutralGrayDark,
      elevation: 8.0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(16.0),
        ),
      ),
    ),
  );

  /// Helper method to build text theme based on brightness
  static TextTheme _buildTextTheme({required bool isLight}) {
    final Color textHighEmphasis =
        isLight ? textHighEmphasisLight : textHighEmphasisDark;
    final Color textMediumEmphasis =
        isLight ? textMediumEmphasisLight : textMediumEmphasisDark;
    final Color textDisabled = isLight ? textDisabledLight : textDisabledDark;

    return TextTheme(
      // Display styles for game titles and major headings
      displayLarge: GoogleFonts.poppins(
        fontSize: 57,
        fontWeight: FontWeight.w700,
        color: textHighEmphasis,
        letterSpacing: -0.25,
      ),
      displayMedium: GoogleFonts.poppins(
        fontSize: 45,
        fontWeight: FontWeight.w700,
        color: textHighEmphasis,
        letterSpacing: 0,
      ),
      displaySmall: GoogleFonts.poppins(
        fontSize: 36,
        fontWeight: FontWeight.w600,
        color: textHighEmphasis,
        letterSpacing: 0,
      ),

      // Headline styles for level titles and section headers
      headlineLarge: GoogleFonts.poppins(
        fontSize: 32,
        fontWeight: FontWeight.w600,
        color: textHighEmphasis,
        letterSpacing: 0,
      ),
      headlineMedium: GoogleFonts.poppins(
        fontSize: 28,
        fontWeight: FontWeight.w600,
        color: textHighEmphasis,
        letterSpacing: 0,
      ),
      headlineSmall: GoogleFonts.poppins(
        fontSize: 24,
        fontWeight: FontWeight.w600,
        color: textHighEmphasis,
        letterSpacing: 0,
      ),

      // Title styles for UI elements and cards
      titleLarge: GoogleFonts.inter(
        fontSize: 22,
        fontWeight: FontWeight.w500,
        color: textHighEmphasis,
        letterSpacing: 0,
      ),
      titleMedium: GoogleFonts.inter(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: textHighEmphasis,
        letterSpacing: 0.15,
      ),
      titleSmall: GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: textHighEmphasis,
        letterSpacing: 0.1,
      ),

      // Body text for game content and descriptions
      bodyLarge: GoogleFonts.inter(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        color: textHighEmphasis,
        letterSpacing: 0.5,
      ),
      bodyMedium: GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: textHighEmphasis,
        letterSpacing: 0.25,
      ),
      bodySmall: GoogleFonts.inter(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: textMediumEmphasis,
        letterSpacing: 0.4,
      ),

      // Label styles for buttons and UI elements
      labelLarge: GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: textHighEmphasis,
        letterSpacing: 0.1,
      ),
      labelMedium: GoogleFonts.roboto(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: textMediumEmphasis,
        letterSpacing: 0.5,
      ),
      labelSmall: GoogleFonts.roboto(
        fontSize: 11,
        fontWeight: FontWeight.w400,
        color: textDisabled,
        letterSpacing: 0.5,
      ),
    );
  }
}
