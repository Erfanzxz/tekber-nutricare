// Dibuat oleh M Erfan Zidni NRP 5026241177
//
// Meter kekuatan kata sandi (4 segmen) dan daftar syarat di layar
// Atur Ulang Kata Sandi. Diperbarui setiap kali isi field berubah.
import 'package:flutter/material.dart';

import '../../../core/design_tokens.dart';
import '../utils/auth_validators.dart';

class PasswordStrengthMeter extends StatelessWidget {
  const PasswordStrengthMeter({super.key, required this.password});

  final String password;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;
    final strength = PasswordStrength.of(password);
    final levelColor = switch (strength) {
      PasswordStrength.empty => colors.onSurfaceVariant,
      PasswordStrength.weak => colors.error,
      PasswordStrength.fair => NutriCareColors.warning,
      PasswordStrength.strong || PasswordStrength.veryStrong => colors.tertiary,
    };

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              for (var i = 0; i < 4; i++) ...[
                if (i > 0) const SizedBox(width: 8),
                Expanded(
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 150),
                    height: 8,
                    decoration: BoxDecoration(
                      color: i < strength.score
                          ? levelColor
                          : colors.outlineVariant.withValues(alpha: 0.5),
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 12),
          Text(
            'Kekuatan sandi: ${strength.label}',
            style: textTheme.bodySmall?.copyWith(color: levelColor, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 12),
          _Rule(label: 'Minimal $minPasswordLength karakter', met: AuthValidators.hasMinLength(password)),
          const SizedBox(height: 8),
          _Rule(label: 'Kombinasi huruf & angka', met: AuthValidators.hasLetterAndDigit(password)),
        ],
      ),
    );
  }
}

class _Rule extends StatelessWidget {
  const _Rule({required this.label, required this.met});

  final String label;
  final bool met;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;

    return Semantics(
      label: '$label, ${met ? 'terpenuhi' : 'belum terpenuhi'}',
      child: ExcludeSemantics(
        child: Row(
          children: [
            Icon(
              met ? Icons.check_circle_outline : Icons.radio_button_unchecked,
              size: 18,
              color: met ? colors.tertiary : colors.outline,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                label,
                style: textTheme.bodySmall?.copyWith(
                  color: colors.onSurfaceVariant,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
// -----------------------------------------------------------------------------
