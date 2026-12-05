// Dibuat oleh M Erfan Zidni NRP 5026241177
//
// State bersama fitur autentikasi (materi W4: State Management + Provider).
// AuthProvider adalah ChangeNotifier yang dipasang dengan ChangeNotifierProvider
// di atas NutriCareApp (lib/main.dart). Layar membaca isLoading lewat
// context.watch, lalu memanggil aksi lewat context.read.
import 'package:flutter/foundation.dart';

import '../services/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  AuthProvider(this._service);

  final AuthService _service;

  bool _isLoading = false;
  String? _resetEmail;

  /// True selama ada permintaan ke Supabase yang sedang berjalan.
  bool get isLoading => _isLoading;

  /// Email yang sedang memakai alur Lupa Password -> Kode OTP -> Atur Ulang.
  String? get resetEmail => _resetEmail;

  // Setiap aksi mengembalikan null jika berhasil, atau pesan error.

  Future<String?> login({required String email, required String password}) {
    return _run(() => _service.signIn(email: email.trim(), password: password));
  }

  Future<String?> register({
    required String namaLengkap,
    required String email,
    required String nrp,
    required String password,
  }) {
    return _run(
      () => _service.signUp(
        namaLengkap: namaLengkap.trim(),
        email: email.trim(),
        nrp: nrp.trim(),
        password: password,
      ),
    );
  }

  Future<String?> sendResetCode(String email) async {
    final cleanEmail = email.trim();
    final error = await _run(() => _service.sendResetCode(cleanEmail));
    if (error == null) {
      _resetEmail = cleanEmail;
      notifyListeners();
    }
    return error;
  }

  Future<String?> resendResetCode() {
    final email = _resetEmail;
    if (email == null) {
      return Future.value('Email belum diisi. Kembali ke halaman Lupa Password.');
    }
    return _run(() => _service.sendResetCode(email));
  }

  Future<String?> verifyResetCode(String code) {
    final email = _resetEmail;
    if (email == null) {
      return Future.value('Email belum diisi. Kembali ke halaman Lupa Password.');
    }
    return _run(() => _service.verifyResetCode(email: email, code: code));
  }

  /// Menyimpan kata sandi baru lalu keluar, karena desain mengarahkan pengguna
  /// untuk masuk ulang dengan kata sandi barunya.
  Future<String?> saveNewPassword(String newPassword) async {
    final error = await _run(() async {
      await _service.updatePassword(newPassword);
      await _service.signOut();
    });
    if (error == null) {
      _resetEmail = null;
      notifyListeners();
    }
    return error;
  }

  Future<void> logout() async {
    try {
      await _service.signOut();
    } on Exception catch (error) {
      // Gagal keluar tidak perlu ditampilkan; sesi lokal tetap dihapus Supabase.
      debugPrint('AuthProvider.logout: $error');
    }
  }

  Future<String?> _run(Future<void> Function() action) async {
    _isLoading = true;
    notifyListeners();
    try {
      await action();
      return null;
    } on AuthFailure catch (failure) {
      return failure.message;
    } on Exception catch (error) {
      // Error di luar Supabase Auth, misalnya Supabase belum diinisialisasi.
      debugPrint('AuthProvider: $error');
      return 'Terjadi kesalahan. Coba lagi beberapa saat lagi.';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
// -----------------------------------------------------------------------------
