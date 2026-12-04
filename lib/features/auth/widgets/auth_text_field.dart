// Dibuat oleh M Erfan Zidni NRP 5026241177
//
// Field form autentikasi: label di atas, petunjuk kecil di kanan label,
// ikon di kiri, dan tombol lihat/sembunyikan untuk kata sandi.
// Status lihat/sembunyikan adalah state lokal (StatefulWidget + setState).
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// filled: abu-abu tanpa garis (Masuk, Lupa Password).
/// outlined: putih bergaris (Daftar akun, Atur ulang kata sandi).
enum AuthFieldStyle { filled, outlined }

class AuthTextField extends StatefulWidget {
  const AuthTextField({
    super.key,
    required this.label,
    required this.controller,
    this.trailingHint,
    this.hintText,
    this.helperText,
    this.prefixIcon,
    this.isPassword = false,
    this.fieldStyle = AuthFieldStyle.filled,
    this.labelStyle,
    this.validator,
    this.keyboardType,
    this.textInputAction,
    this.textCapitalization = TextCapitalization.none,
    this.autofillHints,
    this.inputFormatters,
    this.maxLength,
    this.onChanged,
    this.onFieldSubmitted,
  });

  final String label;
  final TextEditingController controller;
  final String? trailingHint;
  final String? hintText;
  final String? helperText;
  final IconData? prefixIcon;
  final bool isPassword;
  final AuthFieldStyle fieldStyle;
  final TextStyle? labelStyle;
  final FormFieldValidator<String>? validator;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final TextCapitalization textCapitalization;
  final Iterable<String>? autofillHints;
  final List<TextInputFormatter>? inputFormatters;
  final int? maxLength;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onFieldSubmitted;

  @override
  State<AuthTextField> createState() => _AuthTextFieldState();
}

class _AuthTextFieldState extends State<AuthTextField> {
  bool _obscured = true;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;
    final outlined = widget.fieldStyle == AuthFieldStyle.outlined;
    final radius = BorderRadius.circular(14);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(widget.label, style: widget.labelStyle ?? textTheme.labelMedium),
            ),
            if (widget.trailingHint != null)
              Text(
                widget.trailingHint!,
                style: textTheme.bodySmall?.copyWith(
                  color: colors.onSurfaceVariant,
                  fontWeight: FontWeight.w400,
                ),
              ),
          ],
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: widget.controller,
          obscureText: widget.isPassword && _obscured,
          enableSuggestions: !widget.isPassword,
          autocorrect: !widget.isPassword,
          keyboardType: widget.keyboardType,
          textInputAction: widget.textInputAction,
          textCapitalization: widget.textCapitalization,
          autofillHints: widget.autofillHints,
          inputFormatters: widget.inputFormatters,
          maxLength: widget.maxLength,
          validator: widget.validator,
          onChanged: widget.onChanged,
          onFieldSubmitted: widget.onFieldSubmitted,
          style: textTheme.bodyLarge,
          decoration: InputDecoration(
            hintText: widget.hintText,
            helperText: widget.helperText,
            helperStyle: textTheme.bodySmall?.copyWith(
              color: colors.onSurfaceVariant,
              fontWeight: FontWeight.w400,
            ),
            helperMaxLines: 2,
            counterText: '',
            prefixIcon: widget.prefixIcon == null ? null : Icon(widget.prefixIcon, size: 18),
            suffixIcon: widget.isPassword
                ? IconButton(
                    tooltip: _obscured ? 'Tampilkan kata sandi' : 'Sembunyikan kata sandi',
                    icon: Icon(
                      _obscured ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                      size: 18,
                    ),
                    onPressed: () => setState(() => _obscured = !_obscured),
                  )
                : null,
            fillColor: outlined ? colors.surfaceContainerLowest : null,
            enabledBorder: outlined
                ? OutlineInputBorder(
                    borderRadius: radius,
                    borderSide: BorderSide(color: colors.outlineVariant),
                  )
                : null,
          ),
        ),
      ],
    );
  }
}
// -----------------------------------------------------------------------------
