// Dibuat oleh M Erfan Zidni NRP 5026241177
//
// Logo NutriCare: kotak hijau berikon daun + tulisan "NutriCare".
// Versi besar untuk Pilih Peran Akun, versi kecil untuk app bar Daftar akun.
import 'package:flutter/material.dart';

class BrandLogo extends StatelessWidget {
  const BrandLogo.large({super.key}) : _large = true;

  const BrandLogo.small({super.key}) : _large = false;

  final bool _large;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;
    final boxSize = _large ? 40.0 : 32.0;
    final wordStyle = _large ? textTheme.headlineLarge : textTheme.titleMedium;

    return Semantics(
      label: 'NutriCare',
      child: ExcludeSemantics(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: boxSize,
              height: boxSize,
              decoration: BoxDecoration(
                color: colors.primary,
                borderRadius: BorderRadius.circular(_large ? 14 : 8),
              ),
              child: Icon(Icons.eco_outlined, size: _large ? 24 : 18, color: colors.onPrimary),
            ),
            SizedBox(width: _large ? 8 : 10),
            Text.rich(
              TextSpan(
                children: [
                  TextSpan(text: 'Nutri', style: TextStyle(color: colors.primary)),
                  TextSpan(
                    text: 'Care',
                    style: TextStyle(color: _large ? colors.tertiary : colors.primary),
                  ),
                ],
              ),
              style: wordStyle,
            ),
          ],
        ),
      ),
    );
  }
}
// -----------------------------------------------------------------------------
