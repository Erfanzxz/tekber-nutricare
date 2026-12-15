// Dibuat oleh M Erfan Zidni NRP 5026241177
//
// Buat Akun Baru (Mahasiswa) - desain 05-daftar-akun.html, CRUD: Create.
// Mendaftarkan akun di Supabase Auth. Supabase lalu mengirim kode OTP ke email,
// yang dimasukkan di layar Kode OTP (OtpScreen, tujuan signup) sebelum kembali ke Masuk.
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../providers/auth_provider.dart';
import '../theme/auth_theme.dart';
import '../utils/auth_validators.dart';
import '../widgets/auth_text_field.dart';
import '../widgets/auth_widgets.dart';
import '../widgets/brand_logo.dart';
import '../widgets/loading_button.dart';
import 'otp_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _namaController = TextEditingController();
  final _emailController = TextEditingController();
  final _nrpController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();

  @override
  void dispose() {
    _namaController.dispose();
    _emailController.dispose();
    _nrpController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;

    final error = await context.read<AuthProvider>().register(
          namaLengkap: _namaController.text,
          email: _emailController.text,
          nrp: _nrpController.text,
          password: _passwordController.text,
        );
    if (!mounted) return;
    if (error != null) {
      showAuthMessage(context, error);
      return;
    }

    // Supabase mengirim kode OTP ke email: minta pengguna memasukkannya.
    if (context.read<AuthProvider>().pendingSignupEmail != null) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute<void>(
          builder: (_) => const OtpScreen(purpose: OtpPurpose.signup),
        ),
      );
      return;
    }

    // Tanpa verifikasi (Confirm email mati): akun langsung aktif.
    final messenger = ScaffoldMessenger.of(context);
    Navigator.pop(context);
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(content: Text('Akun berhasil dibuat. Silakan masuk.')),
      );
  }

  @override
  Widget build(BuildContext context) => AuthTheme(builder: _buildScreen);

  Widget _buildScreen(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;
    final isLoading = context.watch<AuthProvider>().isLoading;
    final labelStyle = textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w600);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: colors.surfaceContainerLowest,
        title: const BrandLogo.small(),
      ),
      body: Form(
        key: _formKey,
        child: AutofillGroup(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
            children: [
              Text('Daftar akun mahasiswa', style: textTheme.headlineSmall),
              const SizedBox(height: 4),
              Text(
                'Gunakan email resmi kampus ITS untuk mulai memantau gizimu.',
                style: textTheme.bodyLarge?.copyWith(color: colors.onSurfaceVariant),
              ),
              const SizedBox(height: 24),
              AuthTextField(
                label: 'Nama lengkap',
                controller: _namaController,
                fieldStyle: AuthFieldStyle.outlined,
                labelStyle: labelStyle,
                hintText: 'Masukkan nama lengkap',
                textCapitalization: TextCapitalization.words,
                textInputAction: TextInputAction.next,
                autofillHints: const [AutofillHints.name],
                validator: (value) => AuthValidators.notEmpty(value, 'Nama lengkap'),
              ),
              const SizedBox(height: 16),
              AuthTextField(
                label: 'Email ITS',
                controller: _emailController,
                fieldStyle: AuthFieldStyle.outlined,
                labelStyle: labelStyle,
                hintText: 'Masukkan email anda',
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
                autofillHints: const [AutofillHints.email],
                validator: AuthValidators.itsEmail,
              ),
              const SizedBox(height: 16),
              AuthTextField(
                label: 'NRP',
                controller: _nrpController,
                fieldStyle: AuthFieldStyle.outlined,
                labelStyle: labelStyle,
                hintText: 'Masukkan NRP anda',
                keyboardType: TextInputType.number,
                textInputAction: TextInputAction.next,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                maxLength: nrpLength,
                validator: AuthValidators.nrp,
              ),
              const SizedBox(height: 16),
              AuthTextField(
                label: 'Kata sandi',
                controller: _passwordController,
                fieldStyle: AuthFieldStyle.outlined,
                labelStyle: labelStyle,
                hintText: 'Masukkan kata sandi',
                helperText: 'Minimal 8 karakter, kombinasi huruf & angka',
                isPassword: true,
                textInputAction: TextInputAction.next,
                autofillHints: const [AutofillHints.newPassword],
                validator: AuthValidators.newPassword,
              ),
              const SizedBox(height: 16),
              AuthTextField(
                label: 'Konfirmasi kata sandi',
                controller: _confirmController,
                fieldStyle: AuthFieldStyle.outlined,
                labelStyle: labelStyle,
                hintText: 'Ulangi kata sandi',
                isPassword: true,
                textInputAction: TextInputAction.done,
                validator: (value) =>
                    AuthValidators.confirmPassword(value, _passwordController.text),
              ),
              const SizedBox(height: 12),
              FormField<bool>(
                initialValue: false,
                validator: (value) => value == true
                    ? null
                    : 'Centang persetujuan ini untuk melanjutkan pendaftaran.',
                builder: (field) => _ConsentCheckbox(
                  value: field.value ?? false,
                  errorText: field.errorText,
                  onChanged: field.didChange,
                ),
              ),
              const SizedBox(height: 16),
              LoadingButton(label: 'Daftar', isLoading: isLoading, onPressed: _submit),
              const SizedBox(height: 8),
              TextLinkRow(
                text: 'Sudah punya akun?',
                linkLabel: 'Masuk',
                onTap: () => Navigator.pop(context),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ConsentCheckbox extends StatelessWidget {
  const _ConsentCheckbox({required this.value, required this.onChanged, this.errorText});

  final bool value;
  final ValueChanged<bool> onChanged;
  final String? errorText;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        InkWell(
          onTap: () => onChanged(!value),
          borderRadius: BorderRadius.circular(8),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Checkbox(
                value: value,
                onChanged: (checked) => onChanged(checked ?? false),
                visualDensity: VisualDensity.compact,
                // Di desain kotak persetujuan berbentuk lingkaran.
                shape: const CircleBorder(),
              ),
              const SizedBox(width: 4),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(top: 10),
                  child: Text(
                    'Saya menyetujui penggunaan data kesehatan & alergi untuk perhitungan '
                    'target gizi dan konsultasi ahli gizi ITS.',
                    style: textTheme.bodySmall?.copyWith(
                      color: colors.onSurfaceVariant,
                      fontWeight: FontWeight.w400,
                      height: 1.6,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        if (errorText != null)
          Padding(
            padding: const EdgeInsets.only(left: 12, top: 4),
            child: Text(errorText!, style: textTheme.bodySmall?.copyWith(color: colors.error)),
          ),
      ],
    );
  }
}
// -----------------------------------------------------------------------------
