// Dibuat oleh M Erfan Zidni NRP 5026241177
//
// Tema Material 3 NutriCare.
// Struktur mengikuti hasil export Material Theme Builder (materi W4 Material
// Design 3): class MaterialTheme dengan lightScheme() dan light(). Warna diambil
// dari design system NutriCare 2.0 (forest, sage, leaf, surface, dll), dan gaya
// teks memakai role M3 (headline, title, body, label), bukan fontSize manual.
import 'package:flutter/material.dart';

/// Warna design system NutriCare yang tidak punya role di ColorScheme M3.
abstract final class NutriColors {
  static const forest = Color(0xFF305049);
  static const forestPressed = Color(0xFF223934);
  static const sage = Color(0xFF619A8D);
  static const leaf = Color(0xFF448417);
  static const wheat = Color(0xFFEFD1A9);
  static const surfaceWarm = Color(0xFFFBF4EA);
  static const successBg = Color(0xFFEEF5E8);
  static const warning = Color(0xFFD98E2B);
  static const info = Color(0xFF3C7A9E);
  static const disabledBg = Color(0xFFE3E6E5);
  static const disabledText = Color(0xFFA7B0AE);
}

/// Skala tipografi NutriCare yang dipetakan ke role Material 3.
/// display 32 -> headlineLarge, h1 24 -> headlineSmall, h2 20 -> titleLarge,
/// title 17 -> titleMedium, body 15 -> bodyLarge, caption 13 -> bodySmall,
/// button 15 -> labelLarge, label 14 -> labelMedium, overline 11 -> labelSmall.
const nutriTextTheme = TextTheme(
  headlineLarge: TextStyle(fontSize: 32, height: 40 / 32, fontWeight: FontWeight.w700, letterSpacing: 0),
  headlineMedium: TextStyle(fontSize: 28, height: 36 / 28, fontWeight: FontWeight.w700, letterSpacing: 0),
  headlineSmall: TextStyle(fontSize: 24, height: 32 / 24, fontWeight: FontWeight.w700, letterSpacing: 0),
  titleLarge: TextStyle(fontSize: 20, height: 28 / 20, fontWeight: FontWeight.w600, letterSpacing: 0),
  titleMedium: TextStyle(fontSize: 17, height: 24 / 17, fontWeight: FontWeight.w600, letterSpacing: 0),
  titleSmall: TextStyle(fontSize: 14, height: 20 / 14, fontWeight: FontWeight.w600, letterSpacing: 0),
  bodyLarge: TextStyle(fontSize: 15, height: 22 / 15, fontWeight: FontWeight.w400, letterSpacing: 0),
  bodyMedium: TextStyle(fontSize: 14, height: 20 / 14, fontWeight: FontWeight.w400, letterSpacing: 0),
  bodySmall: TextStyle(fontSize: 13, height: 18 / 13, fontWeight: FontWeight.w500, letterSpacing: 0),
  labelLarge: TextStyle(fontSize: 15, height: 20 / 15, fontWeight: FontWeight.w700, letterSpacing: 0),
  labelMedium: TextStyle(fontSize: 14, height: 20 / 14, fontWeight: FontWeight.w600, letterSpacing: 0),
  labelSmall: TextStyle(
    fontSize: 11,
    height: 16 / 11,
    fontWeight: FontWeight.w700,
    letterSpacing: 0.88,
  ),
);

class MaterialTheme {
  final TextTheme textTheme;

  const MaterialTheme(this.textTheme);

  static ColorScheme lightScheme() {
    return const ColorScheme(
      brightness: Brightness.light,
      primary: Color(0xFF305049),
      surfaceTint: Color(0xFF305049),
      onPrimary: Color(0xFFFFFFFF),
      primaryContainer: Color(0xFFC3D2CE),
      onPrimaryContainer: Color(0xFF223934),
      secondary: Color(0xFF619A8D),
      onSecondary: Color(0xFFFFFFFF),
      secondaryContainer: Color(0xFFE3ECE9),
      onSecondaryContainer: Color(0xFF305049),
      tertiary: Color(0xFF448417),
      onTertiary: Color(0xFFFFFFFF),
      tertiaryContainer: Color(0xFFEEF5E8),
      onTertiaryContainer: Color(0xFF2E5A10),
      error: Color(0xFFC2483D),
      onError: Color(0xFFFFFFFF),
      errorContainer: Color(0xFFF8E9E7),
      onErrorContainer: Color(0xFF8A2F27),
      surface: Color(0xFFF1EEEE),
      onSurface: Color(0xFF1C2B28),
      onSurfaceVariant: Color(0xFF5F6E6B),
      outline: Color(0xFF93A09D),
      outlineVariant: Color(0xFFCED4D3),
      shadow: Color(0xFF000000),
      scrim: Color(0xFF000000),
      inverseSurface: Color(0xFF1C2B28),
      onInverseSurface: Color(0xFFF1EEEE),
      inversePrimary: Color(0xFFC3D2CE),
      primaryFixed: Color(0xFFC3D2CE),
      onPrimaryFixed: Color(0xFF1C2B28),
      primaryFixedDim: Color(0xFF9DB5AF),
      onPrimaryFixedVariant: Color(0xFF223934),
      secondaryFixed: Color(0xFFE3ECE9),
      onSecondaryFixed: Color(0xFF1C2B28),
      secondaryFixedDim: Color(0xFFB9D2CB),
      onSecondaryFixedVariant: Color(0xFF4E8073),
      tertiaryFixed: Color(0xFFEEF5E8),
      onTertiaryFixed: Color(0xFF1C2B28),
      tertiaryFixedDim: Color(0xFFC6DDB5),
      onTertiaryFixedVariant: Color(0xFF2E5A10),
      surfaceDim: Color(0xFFE3E0E0),
      surfaceBright: Color(0xFFFFFFFF),
      surfaceContainerLowest: Color(0xFFFFFFFF),
      surfaceContainerLow: Color(0xFFF7F5F5),
      surfaceContainer: Color(0xFFF1EEEE),
      surfaceContainerHigh: Color(0xFFE9E6E6),
      surfaceContainerHighest: Color(0xFFE3E6E5),
    );
  }

  ThemeData light() => theme(lightScheme());

  ThemeData theme(ColorScheme colorScheme) {
    final text = textTheme.apply(
      fontFamily: 'Manrope',
      bodyColor: colorScheme.onSurface,
      displayColor: colorScheme.onSurface,
    );
    final fieldRadius = BorderRadius.circular(14);

    return ThemeData(
      useMaterial3: true,
      brightness: colorScheme.brightness,
      colorScheme: colorScheme,
      fontFamily: 'Manrope',
      textTheme: text,
      scaffoldBackgroundColor: colorScheme.surface,
      canvasColor: colorScheme.surface,
      appBarTheme: AppBarTheme(
        backgroundColor: colorScheme.surface,
        foregroundColor: colorScheme.onSurface,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        // Judul sejajar margin layar 20 px; dengan tombol kembali judul mulai di x = 72
        // (sama seperti header di desain).
        leadingWidth: 52,
        titleSpacing: 20,
        titleTextStyle: text.titleMedium,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size.fromHeight(48),
          shape: const StadiumBorder(),
          backgroundColor: colorScheme.primary,
          foregroundColor: colorScheme.onPrimary,
          disabledBackgroundColor: NutriColors.disabledBg,
          disabledForegroundColor: NutriColors.disabledText,
          textStyle: text.labelLarge,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: colorScheme.primary,
          textStyle: text.bodySmall?.copyWith(fontWeight: FontWeight.w700),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colorScheme.surfaceContainerLow,
        hintStyle: text.bodyLarge?.copyWith(color: colorScheme.outline),
        prefixIconColor: colorScheme.onSurfaceVariant,
        suffixIconColor: colorScheme.onSurfaceVariant,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(borderRadius: fieldRadius, borderSide: BorderSide.none),
        enabledBorder: OutlineInputBorder(borderRadius: fieldRadius, borderSide: BorderSide.none),
        focusedBorder: OutlineInputBorder(
          borderRadius: fieldRadius,
          borderSide: BorderSide(color: colorScheme.secondary, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: fieldRadius,
          borderSide: BorderSide(color: colorScheme.error),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: fieldRadius,
          borderSide: BorderSide(color: colorScheme.error, width: 1.5),
        ),
        errorStyle: text.bodySmall?.copyWith(color: colorScheme.error),
        errorMaxLines: 2,
      ),
      cardTheme: CardThemeData(
        color: colorScheme.surfaceContainerLowest,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      ),
      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? colorScheme.tertiary
              : colorScheme.surfaceContainerLowest,
        ),
        side: BorderSide(color: colorScheme.outlineVariant),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: colorScheme.inverseSurface,
        contentTextStyle: text.bodyMedium?.copyWith(color: colorScheme.onInverseSurface),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
      dividerTheme: DividerThemeData(color: colorScheme.outlineVariant, thickness: 1, space: 1),
      progressIndicatorTheme: ProgressIndicatorThemeData(color: colorScheme.primary),
    );
  }
}
// -----------------------------------------------------------------------------
