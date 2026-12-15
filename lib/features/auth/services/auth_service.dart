// Dibuat oleh M Erfan Zidni NRP 5026241177
//
// Layanan autentikasi ke Supabase Auth (materi W3: Flutter + Supabase).
// Semua akses ke supabase.auth untuk Login, Buat Akun, Lupa Password, Kode OTP,
// dan Atur Ulang Kata Sandi ada di sini, supaya layar hanya mengurus tampilan.
import 'package:supabase_flutter/supabase_flutter.dart';

/// Error autentikasi dengan pesan bahasa Indonesia yang siap ditampilkan.
class AuthFailure implements Exception {
  const AuthFailure(this.message);

  final String message;

  @override
  String toString() => message;
}

class AuthService {
  /// [client] bisa diisi saat pengujian. Jika kosong memakai
  /// Supabase.instance.client yang dibuat di lib/core/supabase_config.dart.
  AuthService({this.client});

  final SupabaseClient? client;

  GoTrueClient get _auth => (client ?? Supabase.instance.client).auth;

  /// Login Akun (Read): masuk dengan email dan kata sandi.
  Future<void> signIn({required String email, required String password}) {
    return _guard(() => _auth.signInWithPassword(email: email, password: password));
  }

  /// Buat Akun Baru (Create): membuat akun di Supabase Auth.
  /// Nama dan NRP dikirim sebagai data pendaftaran; trigger `handle_new_user`
  /// (ERD v1.0) memakainya untuk mengisi tabel `profiles` dan `mahasiswa`.
  ///
  /// Mengembalikan `true` jika Supabase mengirim kode OTP ke email dan pengguna
  /// harus memasukkannya (lihat [verifySignupCode]); `false` jika "Confirm
  /// email" mati sehingga akun langsung aktif.
  Future<bool> signUp({
    required String namaLengkap,
    required String email,
    required String nrp,
    required String password,
  }) async {
    final response = await _guard(
      () => _auth.signUp(
        email: email,
        password: password,
        data: {
          'nama_lengkap': namaLengkap,
          'nrp': nrp,
          'persetujuan_data_at': DateTime.now().toUtc().toIso8601String(),
        },
      ),
    );

    // Jika "Confirm email" aktif, Supabase tidak memberi error untuk email yang
    // sudah terdaftar, tetapi mengembalikan user tanpa identitas.
    final identities = response.user?.identities;
    if (identities != null && identities.isEmpty) {
      throw const AuthFailure(
        'Email ini sudah terdaftar. Silakan masuk atau gunakan Lupa kata sandi.',
      );
    }

    // Tanpa sesi berarti Supabase menunggu verifikasi kode di email.
    if (response.session == null) return true;

    // "Confirm email" mati: akun langsung aktif. Desain mengarahkan pengguna ke
    // halaman Masuk setelah daftar, jadi sesi yang terbentuk ditutup dulu.
    await _guard(() => _auth.signOut());
    return false;
  }

  /// Buat Akun Baru, verifikasi (Read, Delete): memeriksa kode OTP pendaftaran.
  /// Kode yang berhasil dipakai langsung tidak berlaku lagi di Supabase.
  /// Verifikasi membuka sesi, jadi ditutup agar pengguna masuk dari halaman Masuk.
  Future<void> verifySignupCode({required String email, required String code}) async {
    await _guard(
      () => _auth.verifyOTP(email: email, token: code, type: OtpType.signup),
    );
    await _guard(() => _auth.signOut());
  }

  /// Buat Akun Baru, kirim ulang (Create): meminta kode pendaftaran baru.
  Future<void> resendSignupCode(String email) {
    return _guard(() => _auth.resend(type: OtpType.signup, email: email));
  }

  /// Lupa Password (Create, Read): meminta Supabase mengirim kode OTP ke email.
  Future<void> sendResetCode(String email) {
    return _guard(() => _auth.resetPasswordForEmail(email));
  }

  /// Kode OTP (Read, Delete): memeriksa kode. Kode yang berhasil dipakai
  /// langsung tidak berlaku lagi di Supabase.
  Future<void> verifyResetCode({required String email, required String code}) {
    return _guard(
      () => _auth.verifyOTP(email: email, token: code, type: OtpType.recovery),
    );
  }

  /// Atur Ulang Kata Sandi (Update): menyimpan kata sandi baru untuk sesi
  /// yang terbentuk setelah kode OTP terverifikasi.
  Future<void> updatePassword(String newPassword) {
    return _guard(() => _auth.updateUser(UserAttributes(password: newPassword)));
  }

  Future<void> signOut() => _guard(() => _auth.signOut());

  Future<T> _guard<T>(Future<T> Function() action) async {
    try {
      return await action();
    } on AuthException catch (error) {
      throw AuthFailure(messageFor(error));
    }
  }

  /// Menerjemahkan error Supabase Auth ke pesan untuk pengguna.
  static String messageFor(AuthException error) {
    // Trigger handle_new_user yang gagal (mis. NRP kembar) dikirim sebagai status 500.
    if (error.message.contains('Database error saving new user')) {
      return 'Pendaftaran gagal disimpan. Pastikan NRP belum pernah didaftarkan.';
    }
    if (error is AuthRetryableFetchException) {
      return 'Gagal terhubung ke server. Periksa koneksi internetmu lalu coba lagi.';
    }
    if (error is AuthWeakPasswordException) {
      return 'Kata sandi terlalu lemah. Gunakan minimal 8 karakter dengan huruf dan angka.';
    }
    switch (error.code) {
      case 'invalid_credentials':
        return 'Email atau kata sandi salah.';
      case 'email_not_confirmed':
        return 'Email belum diverifikasi. Buka email dari NutriCare lalu klik tautan verifikasi.';
      case 'user_already_exists':
      case 'email_exists':
        return 'Email ini sudah terdaftar. Silakan masuk atau gunakan Lupa kata sandi.';
      case 'otp_expired':
        return 'Kode OTP salah atau sudah kedaluwarsa. Minta kode baru lalu coba lagi.';
      case 'same_password':
        return 'Kata sandi baru harus berbeda dari kata sandi lama.';
      case 'weak_password':
        return 'Kata sandi terlalu lemah. Gunakan minimal 8 karakter dengan huruf dan angka.';
      case 'email_address_invalid':
        return 'Format email tidak valid.';
      case 'over_email_send_rate_limit':
      case 'over_request_rate_limit':
        return 'Terlalu banyak percobaan. Tunggu beberapa saat lalu coba lagi.';
      case 'signup_disabled':
        return 'Pendaftaran akun sedang ditutup.';
      case 'session_not_found':
      case 'session_expired':
        return 'Sesi sudah berakhir. Ulangi langkah dari awal.';
    }
    if (error.statusCode == '429') {
      return 'Terlalu banyak percobaan. Tunggu beberapa saat lalu coba lagi.';
    }
    return 'Terjadi kesalahan. Coba lagi beberapa saat lagi.';
  }
}
// -----------------------------------------------------------------------------
