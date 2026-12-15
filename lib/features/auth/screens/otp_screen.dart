// Dibuat oleh M Erfan Zidni NRP 5026241177
//
// Kode OTP (Mahasiswa) - desain 07-kode-otp.html, CRUD: Create, Read, Delete.
// Memeriksa kode OTP dari email (Read). Kode yang sudah dipakai langsung tidak
// berlaku lagi (Delete), dan kode baru bisa diminta ulang (Create).
// Layar yang sama dipakai dua kali: setelah Lupa Password (atur ulang sandi) dan
// setelah Buat Akun Baru (verifikasi email), dibedakan oleh [OtpPurpose].
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/auth_provider.dart';
import '../theme/auth_theme.dart';
import '../widgets/auth_widgets.dart';
import '../widgets/loading_button.dart';
import '../widgets/otp_input.dart';
import '../widgets/expert_auth_widgets.dart';
import 'new_password_screen.dart';
import 'register_screen.dart';

/// Jeda sebelum kode baru boleh diminta (batas bawaan Supabase: 60 detik).
const resendCooldown = Duration(seconds: 60);

/// Untuk apa kode OTP dimasukkan.
enum OtpPurpose {
  /// Setelah Lupa Password: kode benar membuka layar atur ulang kata sandi.
  resetPassword,

  /// Setelah Buat Akun Baru: kode benar memverifikasi email, lalu kembali ke Masuk.
  signup,
}

class OtpScreen extends StatefulWidget {
  const OtpScreen({super.key, this.expert = false, this.purpose = OtpPurpose.resetPassword});

  /// true = alur Ahli Gizi.
  final bool expert;

  final OtpPurpose purpose;

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  final _codeController = TextEditingController();
  Timer? _timer;
  int _secondsLeft = resendCooldown.inSeconds;
  String? _error;

  @override
  void initState() {
    super.initState();
    _startCooldown();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _codeController.dispose();
    super.dispose();
  }

  void _startCooldown() {
    _timer?.cancel();
    setState(() => _secondsLeft = resendCooldown.inSeconds);
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsLeft <= 1) timer.cancel();
      setState(() => _secondsLeft--);
    });
  }

  Future<void> _submit() async {
    FocusScope.of(context).unfocus();
    if (_codeController.text.length < otpLength) {
      setState(() => _error = 'Masukkan $otpLength digit kode OTP.');
      return;
    }
    setState(() => _error = null);

    final auth = context.read<AuthProvider>();
    final error = _isSignup
        ? await auth.verifySignupCode(_codeController.text)
        : await auth.verifyResetCode(_codeController.text);
    if (!mounted) return;
    if (error != null) {
      setState(() => _error = error);
      return;
    }
    if (_isSignup) {
      // Email sudah terverifikasi: kembali ke halaman Masuk (halaman pertama).
      final messenger = ScaffoldMessenger.of(context);
      Navigator.of(context).popUntil((route) => route.isFirst);
      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(const SnackBar(content: Text('Email terverifikasi. Silakan masuk.')));
      return;
    }
    Navigator.pushReplacement(
      context,
      MaterialPageRoute<void>(
        builder: (_) => NewPasswordScreen(expert: widget.expert),
      ),
    );
  }

  Future<void> _resend() async {
    final auth = context.read<AuthProvider>();
    final error = _isSignup ? await auth.resendSignupCode() : await auth.resendResetCode();
    if (!mounted) return;
    if (error != null) {
      showAuthMessage(context, error);
      return;
    }
    _codeController.clear();
    setState(() => _error = null);
    _startCooldown();
    showAuthMessage(context, 'Kode baru sudah dikirim ke emailmu.');
  }

  bool get _isSignup => widget.purpose == OtpPurpose.signup;

  String get _countdownText {
    final minutes = _secondsLeft ~/ 60;
    final seconds = (_secondsLeft % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  @override
  Widget build(BuildContext context) => AuthTheme(builder: _buildScreen);

  Widget _buildScreen(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;
    final auth = context.watch<AuthProvider>();

    return Scaffold(
      appBar: AppBar(title: Text(_isSignup ? 'Verifikasi Email' : 'Lupa Password')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
        children: [
          Text(
            _isSignup
                ? 'Akunmu sudah dibuat. Masukkan $otpLength digit kode OTP yang dikirim ke emailmu '
                      'untuk memverifikasi akun.'
                : widget.expert
                ? 'Cek kotak masuk email profesionalmu, lalu masukkan $otpLength digit kode OTP untuk melanjutkan.'
                : 'Cek kotak masuk emailmu, lalu masukkan $otpLength digit kode OTP untuk melanjutkan '
                      'pemantauan gizimu.',
            style: textTheme.bodyLarge?.copyWith(color: colors.onSurfaceVariant),
          ),
          const SizedBox(height: 24),
          AuthCard(
            children: [
              Row(
                children: [
                  Text('Menunggu Kode OTP', style: textTheme.labelMedium),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      (_isSignup ? auth.pendingSignupEmail : auth.resetEmail) ?? '',
                      textAlign: TextAlign.end,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.bodySmall?.copyWith(
                        color: colors.onSurfaceVariant,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              OtpInput(
                controller: _codeController,
                hasError: _error != null,
                onCompleted: (_) => FocusScope.of(context).unfocus(),
              ),
              if (_error != null) ...[
                const SizedBox(height: 8),
                Text(_error!, style: textTheme.bodySmall?.copyWith(color: colors.error)),
              ],
              const SizedBox(height: 16),
              LoadingButton(
                label: _isSignup ? 'Verifikasi' : 'Masukkan kode OTP',
                icon: Icons.arrow_forward,
                isLoading: auth.isLoading,
                onPressed: _submit,
              ),
              Center(
                child: TextButton(
                  onPressed: _secondsLeft > 0 || auth.isLoading ? null : _resend,
                  child: Text(
                    _secondsLeft > 0 ? 'Kirim ulang kode dalam $_countdownText' : 'Kirim ulang kode',
                  ),
                ),
              ),
              const OrDivider(),
              const SizedBox(height: 20),
              widget.expert ? const ExpertHelpCard() : const TipsCard(),
            ],
          ),
          const SizedBox(height: 32),
          if (!widget.expert && !_isSignup)
          TextLinkRow(
            text: 'Belum punya akun NutriCare?',
            linkLabel: 'Daftar akun baru',
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute<void>(builder: (_) => const RegisterScreen()),
            ),
          ),
          const SizedBox(height: 16),
          const PrivacyNote(),
        ],
      ),
    );
  }
}
// -----------------------------------------------------------------------------