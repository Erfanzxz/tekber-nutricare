// Dibuat oleh M Erfan Zidni NRP 5026241177
//
// Komponen kecil yang dipakai berulang di layar autentikasi:
// kartu putih, kartu tips, catatan privasi, pemisah, baris tautan, dan
// SnackBar pesan. Ahli Gizi bisa memakai komponen yang sama.
import 'package:flutter/material.dart';

/// Menampilkan pesan singkat di bawah layar (SnackBar dari tema).
void showAuthMessage(BuildContext context, String message) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));
}

/// Kartu putih berisi form (radius 24, padding 20).
class AuthCard extends StatelessWidget {
  const AuthCard({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: children),
      ),
    );
  }
}

class TipsCard extends StatelessWidget {
  const TipsCard({super.key});

  static const tip =
      'Selaraskan menu makan siang di Kantin Pusat dengan target harian proteinmu hari ini.';

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 1),
            child: Icon(Icons.eco_outlined, size: 18, color: colors.primary),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: 'Tips NutriCare: ',
                    style: TextStyle(color: colors.primary, fontWeight: FontWeight.w600),
                  ),
                  const TextSpan(text: tip),
                ],
              ),
              style: textTheme.bodySmall?.copyWith(
                color: colors.onSurfaceVariant,
                fontWeight: FontWeight.w400,
                height: 1.6,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class PrivacyNote extends StatelessWidget {
  const PrivacyNote({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow.withValues(alpha: 0.8),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(color: colors.surfaceContainerLow, shape: BoxShape.circle),
            child: Icon(Icons.verified_user_outlined, size: 18, color: colors.primary),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              'Data kesehatan dan riwayat makanmu dilindungi dengan standar privasi medis kampus ITS.',
              style: textTheme.bodySmall?.copyWith(
                color: colors.onSurfaceVariant,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Garis pemisah, dengan teks kecil di tengah jika [label] diisi.
class OrDivider extends StatelessWidget {
  const OrDivider({super.key, this.label});

  final String? label;

  @override
  Widget build(BuildContext context) {
    if (label == null) return const Divider();
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;

    return Row(
      children: [
        const Expanded(child: Divider()),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text(
            label!.toUpperCase(),
            style: textTheme.labelSmall?.copyWith(
              color: colors.onSurfaceVariant,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        const Expanded(child: Divider()),
      ],
    );
  }
}

/// Teks biasa diikuti tautan, misalnya "Belum punya akun NutriCare? Daftar akun baru".
class TextLinkRow extends StatelessWidget {
  const TextLinkRow({
    super.key,
    required this.text,
    required this.linkLabel,
    required this.onTap,
    this.style,
  });

  final String text;
  final String linkLabel;
  final VoidCallback onTap;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final base = (style ?? Theme.of(context).textTheme.bodyLarge)!;

    return Wrap(
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Text(text, style: base.copyWith(color: colors.onSurfaceVariant)),
        TextButton(
          onPressed: onTap,
          style: TextButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 12),
            minimumSize: Size.zero,
            textStyle: base.copyWith(fontWeight: FontWeight.w700),
          ),
          child: Text(linkLabel),
        ),
      ],
    );
  }
}
// -----------------------------------------------------------------------------
