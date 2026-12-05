// Dibuat oleh M Erfan Zidni NRP 5026241177
//
// Tema Material 3 untuk layar autentikasi (format ekspor Material Theme Builder,
// materi W4). Warna memakai token tim di lib/core/design_tokens.dart.
import 'package:flutter/material.dart';

import '../../../core/design_tokens.dart';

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
      primary: NutriCareColors.forest,
      surfaceTint: NutriCareColors.forest,
      onPrimary: NutriCareColors.surface,
      primaryContainer: NutriCareColors.textOnBrandMuted,
      onPrimaryContainer: NutriCareColors.forestPressed,
      secondary: NutriCareColors.sage,
      onSecondary: NutriCareColors.surface,
      secondaryContainer: Color(0xFFE3ECE9),
      onSecondaryContainer: NutriCareColors.forest,
      tertiary: NutriCareColors.leaf,
      onTertiary: NutriCareColors.surface,
      tertiaryContainer: NutriCareColors.successBg,
      onTertiaryContainer: Color(0xFF2E5A10),
      error: NutriCareColors.error,
      onError: NutriCareColors.surface,
      errorContainer: NutriCareColors.errorBg,
      onErrorContainer: Color(0xFF8A2F27),
      surface: NutriCareColors.snow,
      onSurface: NutriCareColors.textPrimary,
      onSurfaceVariant: NutriCareColors.textSecondary,
      outline: NutriCareColors.textTertiary,
      outlineVariant: NutriCareColors.border,
      shadow: Color(0xFF000000),
      scrim: Color(0xFF000000),
      inverseSurface: NutriCareColors.textPrimary,
      onInverseSurface: NutriCareColors.snow,
      inversePrimary: NutriCareColors.textOnBrandMuted,
      primaryFixed: NutriCareColors.textOnBrandMuted,
      onPrimaryFixed: NutriCareColors.textPrimary,
      primaryFixedDim: Color(0xFF9DB5AF),
      onPrimaryFixedVariant: NutriCareColors.forestPressed,
      secondaryFixed: Color(0xFFE3ECE9),
      onSecondaryFixed: NutriCareColors.textPrimary,
      secondaryFixedDim: Color(0xFFB9D2CB),
      onSecondaryFixedVariant: NutriCareColors.sagePressed,
      tertiaryFixed: NutriCareColors.successBg,
      onTertiaryFixed: NutriCareColors.textPrimary,
      tertiaryFixedDim: Color(0xFFC6DDB5),
      onTertiaryFixedVariant: Color(0xFF2E5A10),
      surfaceDim: Color(0xFFE3E0E0),
      surfaceBright: NutriCareColors.surface,
      surfaceContainerLowest: NutriCareColors.surface,
      surfaceContainerLow: NutriCareColors.surfaceSubtle,
      surfaceContainer: NutriCareColors.snow,
      surfaceContainerHigh: Color(0xFFE9E6E6),
      surfaceContainerHighest: NutriCareColors.disabledBg,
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
          disabledBackgroundColor: NutriCareColors.disabledBg,
          disabledForegroundColor: NutriCareColors.disabledText,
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
/// Memasang tema auth hanya untuk layar autentikasi, sehingga tema aplikasi
/// (buildAppTheme di lib/core/theme.dart) dan halaman tim lain tidak berubah.
class AuthTheme extends StatelessWidget {
  const AuthTheme({super.key, required this.builder});

  /// Dibangun dengan context yang sudah berada di bawah tema auth.
  final WidgetBuilder builder;

  static final ThemeData data = const MaterialTheme(nutriTextTheme).light();

  @override
  Widget build(BuildContext context) {
    return Theme(data: data, child: Builder(builder: builder));
  }
}
// -----------------------------------------------------------------------------
