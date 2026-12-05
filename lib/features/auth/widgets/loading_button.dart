// Dibuat oleh M Erfan Zidni NRP 5026241177
//
// Tombol utama (FilledButton, bentuk pill 48 px dari tema) yang menampilkan
// indikator loading selama permintaan ke Supabase berjalan.
import 'package:flutter/material.dart';

class LoadingButton extends StatelessWidget {
  const LoadingButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.isLoading = false,
    this.icon,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return FilledButton(
      // Saat loading tombol tetap berwarna tetapi tidak menjalankan aksi lagi.
      onPressed: onPressed == null ? null : (isLoading ? () {} : onPressed),
      child: isLoading
          ? SizedBox.square(
              dimension: 20,
              child: CircularProgressIndicator(
                strokeWidth: 2.4,
                color: colors.onPrimary,
                semanticsLabel: 'Memproses',
              ),
            )
          : Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Flexible(child: Text(label, overflow: TextOverflow.ellipsis)),
                if (icon != null) ...[
                  const SizedBox(width: 8),
                  Icon(icon, size: 18),
                ],
              ],
            ),
    );
  }
}
// -----------------------------------------------------------------------------
