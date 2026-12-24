import 'package:flutter/material.dart';

class AgrovaTheme {
  // Natural farming palette: Green, White & Brown
  static const Color primaryGreen = Color(0xFF2E6F40);
  static const Color deepForestGreen = Color(0xFF1E4D2B);
  static const Color softSage = Color(0xFFEAF2EC);
  static const Color earthBrown = Color(0xFF6D4C41);
  static const Color richSoilBrown = Color(0xFF4E342E);
  static const Color warmWhite = Color(0xFFFAF9F6);
  static const Color pureWhite = Color(0xFFFFFFFF);
  static const Color darkInk = Color(0xFF1C241E);

  static ThemeData get lightTheme {
    final colorScheme = ColorScheme(
      brightness: Brightness.light,
      primary: primaryGreen,
      onPrimary: pureWhite,
      primaryContainer: softSage,
      onPrimaryContainer: deepForestGreen,
      secondary: earthBrown,
      onSecondary: pureWhite,
      secondaryContainer: const Color(0xFFEFE6E2),
      onSecondaryContainer: richSoilBrown,
      tertiary: const Color(0xFF558B2F),
      onTertiary: pureWhite,
      error: const Color(0xFFB3261E),
      onError: pureWhite,
      surface: pureWhite,
      onSurface: darkInk,
      onSurfaceVariant: const Color(0xFF4A534C),
      outline: const Color(0xFFC5CEC7),
      outlineVariant: const Color(0xFFDDE3DE),
      surfaceContainerHighest: const Color(0xFFF0F2EF),
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: warmWhite,
      textTheme: const TextTheme(
        headlineMedium: TextStyle(color: darkInk, fontWeight: FontWeight.w800),
        headlineSmall: TextStyle(color: darkInk, fontWeight: FontWeight.w700),
        titleLarge: TextStyle(color: darkInk, fontWeight: FontWeight.w700),
        titleMedium: TextStyle(color: darkInk, fontWeight: FontWeight.w700),
        titleSmall: TextStyle(color: darkInk, fontWeight: FontWeight.w600),
        bodyLarge: TextStyle(color: darkInk, height: 1.5),
        bodyMedium: TextStyle(color: darkInk, height: 1.45),
        bodySmall: TextStyle(color: Color(0xFF4A534C), height: 1.35),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: warmWhite,
        foregroundColor: darkInk,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: darkInk,
          letterSpacing: -0.3,
        ),
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        color: pureWhite,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: const BorderSide(color: Color(0xFFDDE3DE)),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: pureWhite,
        selectedColor: softSage,
        labelStyle: const TextStyle(color: darkInk, fontWeight: FontWeight.w600),
        side: const BorderSide(color: Color(0xFFC5CEC7)),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: primaryGreen,
          foregroundColor: pureWhite,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: pureWhite,
        indicatorColor: softSage,
        iconTheme: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const IconThemeData(color: primaryGreen);
          }
          return const IconThemeData(color: earthBrown);
        }),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const TextStyle(
              color: primaryGreen,
              fontSize: 12,
              fontWeight: FontWeight.w700,
            );
          }
          return const TextStyle(
            color: earthBrown,
            fontSize: 12,
            fontWeight: FontWeight.w500,
          );
        }),
        elevation: 2,
        height: 68,
      ),
    );
  }

  static ThemeData get darkTheme {
    final colorScheme = ColorScheme(
      brightness: Brightness.dark,
      primary: const Color(0xFF7BC48D),
      onPrimary: const Color(0xFF0E2B16),
      primaryContainer: const Color(0xFF214D2D),
      onPrimaryContainer: const Color(0xFFD5F0DC),
      secondary: const Color(0xFFBCAAA4),
      onSecondary: const Color(0xFF321E18),
      secondaryContainer: const Color(0xFF4E342E),
      onSecondaryContainer: const Color(0xFFEFE6E2),
      tertiary: const Color(0xFF9CCC65),
      onTertiary: const Color(0xFF1D330B),
      error: const Color(0xFFF2B8B5),
      onError: const Color(0xFF601410),
      surface: const Color(0xFF181D19),
      onSurface: const Color(0xFFF2F5F2),
      onSurfaceVariant: const Color(0xFFBFC8C1),
      outline: const Color(0xFF455047),
      outlineVariant: const Color(0xFF2F3831),
      surfaceContainerHighest: const Color(0xFF252C26),
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: const Color(0xFF121613),
      appBarTheme: const AppBarTheme(
        backgroundColor: Color(0xFF121613),
        foregroundColor: Color(0xFFF2F5F2),
        elevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: Color(0xFFF2F5F2),
          letterSpacing: -0.3,
        ),
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        color: const Color(0xFF1D231E),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: const BorderSide(color: Color(0xFF2F3831)),
        ),
      ),
      chipTheme: ChipThemeData(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: const Color(0xFF181D19),
        indicatorColor: const Color(0xFF214D2D),
        height: 68,
      ),
    );
  }
}
