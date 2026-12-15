// Dibuat oleh M Erfan Zidni NRP 5026241177
//
import 'package:flutter/material.dart';

// Warna diambil dari desain Figma NutriCare.
class AppColors {
  static const Color background = Color(0xFFF1EEEE);
  static const Color primary = Color(0xFF305049); // hijau tua
  // hijau muda (track ring)
  static const Color primaryLight = Color(0xFF619A8D);
  static const Color cream = Color(0xFFEFD1A9); // teks di atas kartu hijau
  static const Color track = Color(0xFFD9D9D9); // track progress bar
}

ThemeData buildAppTheme() {
  return ThemeData(
    useMaterial3: true,
    colorSchemeSeed: AppColors.primary,
    scaffoldBackgroundColor: AppColors.background,
  );
}
