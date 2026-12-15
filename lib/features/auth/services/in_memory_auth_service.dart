// Dibuat oleh M Erfan Zidni NRP 5026241177
//
// AuthService versi demo untuk DATA_SOURCE=memory (bawaan proyek), supaya alur
// auth bisa dicoba tanpa Supabase. Data hanya disimpan selama aplikasi hidup.
// - Login: email yang belum "didaftarkan" diterima dengan kata sandi apa pun.
// - Lupa Password dan Buat Akun Baru: kode OTP selalu [demoOtp].
import 'package:supabase_flutter/supabase_flutter.dart';

import 'auth_service.dart';

class InMemoryAuthService implements AuthService {
  static const demoOtp = '123456';

  final _passwords = <String, String>{};
  String? _verifiedEmail;

  @override
  SupabaseClient? get client => null;

  @override
  Future<void> signIn({required String email, required String password}) async {
    final saved = _passwords[email.toLowerCase()];
    if (saved != null && saved != password) {
      throw const AuthFailure('Email atau kata sandi salah.');
    }
  }

  @override
  Future<bool> signUp({
    required String namaLengkap,
    required String email,
    required String nrp,
    required String password,
  }) async {
    final key = email.toLowerCase();
    if (_passwords.containsKey(key)) {
      throw const AuthFailure(
        'Email ini sudah terdaftar. Silakan masuk atau gunakan Lupa kata sandi.',
      );
    }
    _passwords[key] = password;
    // Seperti Supabase dengan "Confirm email" aktif: pengguna harus memasukkan kode.
    return true;
  }

  @override
  Future<void> verifySignupCode({required String email, required String code}) async {
    if (code != demoOtp) {
      throw const AuthFailure('Kode OTP salah. Mode demo memakai kode $demoOtp.');
    }
  }

  @override
  Future<void> resendSignupCode(String email) async {}

  @override
  Future<void> sendResetCode(String email) async {}

  @override
  Future<void> verifyResetCode({required String email, required String code}) async {
    if (code != demoOtp) {
      throw const AuthFailure('Kode OTP salah. Mode demo memakai kode $demoOtp.');
    }
    _verifiedEmail = email.toLowerCase();
  }

  @override
  Future<void> updatePassword(String newPassword) async {
    final email = _verifiedEmail;
    if (email == null) {
      throw const AuthFailure('Sesi sudah berakhir. Ulangi langkah dari awal.');
    }
    _passwords[email] = newPassword;
  }

  @override
  Future<void> signOut() async => _verifiedEmail = null;
}
// -----------------------------------------------------------------------------
