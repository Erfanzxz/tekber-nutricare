// Dibuat oleh M Erfan Zidni NRP 5026241177
//
// Input kode OTP berbentuk kotak per digit.
// Di balik kotak ada satu TextField tak terlihat, sehingga ketik, hapus,
// tempel, dan isi otomatis kode dari keyboard tetap bekerja normal.
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Supabase Auth mengirim kode OTP email sepanjang 6 digit (bawaan).
const otpLength = 6;

class OtpInput extends StatefulWidget {
  const OtpInput({
    super.key,
    required this.controller,
    this.length = otpLength,
    this.hasError = false,
    this.onCompleted,
  });

  final TextEditingController controller;
  final int length;
  final bool hasError;
  final ValueChanged<String>? onCompleted;

  @override
  State<OtpInput> createState() => _OtpInputState();
}

class _OtpInputState extends State<OtpInput> {
  final _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(_refresh);
    widget.controller.addListener(_refresh);
  }

  @override
  void dispose() {
    widget.controller.removeListener(_refresh);
    _focusNode.dispose();
    super.dispose();
  }

  void _refresh() => setState(() {});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;
    final code = widget.controller.text;
    final activeIndex = code.length.clamp(0, widget.length - 1);

    return SizedBox(
      height: 48,
      child: Stack(
        children: [
          Row(
            children: [
              for (var i = 0; i < widget.length; i++) ...[
                if (i > 0) const SizedBox(width: 8),
                Expanded(
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 150),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: colors.outline,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        width: 2,
                        color: widget.hasError
                            ? colors.error
                            : (_focusNode.hasFocus && i == activeIndex)
                                ? colors.secondary
                                : Colors.transparent,
                      ),
                    ),
                    child: Text(
                      i < code.length ? code[i] : '',
                      style: textTheme.titleMedium?.copyWith(
                        color: colors.onPrimary,
                        fontFeatures: const [FontFeature.tabularFigures()],
                      ),
                    ),
                  ),
                ),
              ],
            ],
          ),
          Positioned.fill(
            child: Semantics(
              label: 'Kode OTP $otpLength digit',
              child: TextField(
                controller: widget.controller,
                focusNode: _focusNode,
                keyboardType: TextInputType.number,
                textInputAction: TextInputAction.done,
                autofillHints: const [AutofillHints.oneTimeCode],
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(widget.length),
                ],
                showCursor: false,
                enableInteractiveSelection: false,
                expands: true,
                maxLines: null,
                style: const TextStyle(color: Colors.transparent),
                decoration: const InputDecoration(
                  filled: false,
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  contentPadding: EdgeInsets.zero,
                ),
                onChanged: (value) {
                  if (value.length == widget.length) widget.onCompleted?.call(value);
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
// -----------------------------------------------------------------------------
