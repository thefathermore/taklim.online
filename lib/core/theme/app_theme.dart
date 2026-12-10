import 'package:material_ui/material_ui.dart';

/// Warm, calm Material 3 palette with deep night-indigo surfaces and amber
/// flame accents.
class AppTheme {
  AppTheme._();

  static const Color nightIndigo = Color(0xFF0E1324);
  static const Color nightIndigoSurface = Color(0xFF161C33);
  static const Color nightIndigoCard = Color(0xFF1E2644);
  static const Color amberFlame = Color(0xFFF59E0B);
  static const Color amberFlameLight = Color(0xFFFBBF24);
  static const Color amberFlameDeep = Color(0xFFD97706);
  static const Color warmParchment = Color(0xFFFAF8F5);
  static const Color warmCardLight = Color(0xFFFFFFFF);
  static const Color sageGreen = Color(0xFF34D399);
  static const Color softCoral = Color(0xFFF87171);

  static ThemeData dark() {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: amberFlame,
      brightness: Brightness.dark,
      primary: amberFlame,
      onPrimary: nightIndigo,
      secondary: amberFlameLight,
      surface: nightIndigoSurface,
      surfaceContainerLowest: nightIndigo,
      surfaceContainerLow: nightIndigoSurface,
      surfaceContainer: nightIndigoCard,
      surfaceContainerHigh: const Color(0xFF252F52),
      error: softCoral,
    );

    return _baseTheme(colorScheme, nightIndigo);
  }

  static ThemeData light() {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: amberFlameDeep,
      brightness: Brightness.light,
      primary: amberFlameDeep,
      onPrimary: Colors.white,
      secondary: nightIndigoCard,
      surface: warmParchment,
      surfaceContainerLowest: warmCardLight,
      surfaceContainerLow: const Color(0xFFF3EFE8),
      surfaceContainer: const Color(0xFFECE6DC),
    );

    return _baseTheme(colorScheme, warmParchment);
  }

  static ThemeData _baseTheme(ColorScheme colorScheme, Color scaffoldBg) {
    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: scaffoldBg,
      appBarTheme: AppBarTheme(
        backgroundColor: scaffoldBg,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w700,
          color: colorScheme.onSurface,
        ),
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        color: colorScheme.surfaceContainer,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        margin: EdgeInsets.zero,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(48, 52),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(48, 48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(
          minimumSize: const Size(48, 48),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colorScheme.surfaceContainerLow,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
      ),
    );
  }
}
