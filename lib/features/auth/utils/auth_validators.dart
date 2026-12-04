// Dibuat oleh M Erfan Zidni NRP 5026241177
//
// Validasi form autentikasi. Setiap fungsi mengembalikan null jika valid,
// atau pesan error untuk ditampilkan di bawah field (TextFormField.validator).

final _emailPattern = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$');
final _hasLetter = RegExp(r'[A-Za-z]');
final _hasDigit = RegExp(r'\d');
final _hasUpper = RegExp(r'[A-Z]');
final _hasLower = RegExp(r'[a-z]');
final _hasSymbol = RegExp(r'[^A-Za-z0-9]');

/// Panjang minimal kata sandi (desain: "Minimal 8 karakter").
const minPasswordLength = 8;

/// Panjang NRP ITS, contoh 5026241177.
const nrpLength = 10;

abstract final class AuthValidators {
  static String? notEmpty(String? value, String fieldName) {
    if (value == null || value.trim().isEmpty) return '$fieldName wajib diisi.';
    return null;
  }

  /// Email untuk Login dan Lupa Password. Supabase Auth masuk dengan email,
  /// jadi NRP atau username belum bisa dipakai.
  static String? loginEmail(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return 'Email wajib diisi.';
    if (!text.contains('@')) {
      return 'Gunakan email yang dipakai saat daftar. Masuk dengan NRP belum tersedia.';
    }
    if (!_emailPattern.hasMatch(text)) return 'Format email tidak valid.';
    return null;
  }

  /// Email untuk Buat Akun: harus email resmi kampus ITS (domain its.ac.id).
  static String? itsEmail(String? value) {
    final text = value?.trim().toLowerCase() ?? '';
    if (text.isEmpty) return 'Email ITS wajib diisi.';
    if (!_emailPattern.hasMatch(text)) return 'Format email tidak valid.';
    final domain = text.split('@').last;
    if (domain != 'its.ac.id' && !domain.endsWith('.its.ac.id')) {
      return 'Gunakan email resmi kampus ITS (berakhiran its.ac.id).';
    }
    return null;
  }

  static String? nrp(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return 'NRP wajib diisi.';
    if (!RegExp(r'^\d+$').hasMatch(text)) return 'NRP hanya berisi angka.';
    if (text.length != nrpLength) return 'NRP terdiri dari $nrpLength digit.';
    return null;
  }

  /// Kata sandi saat login: cukup tidak kosong.
  static String? loginPassword(String? value) {
    if (value == null || value.isEmpty) return 'Kata sandi wajib diisi.';
    return null;
  }

  /// Kata sandi baru (Buat Akun dan Atur Ulang): minimal 8 karakter,
  /// kombinasi huruf dan angka.
  static String? newPassword(String? value) {
    final text = value ?? '';
    if (text.isEmpty) return 'Kata sandi wajib diisi.';
    if (text.length < minPasswordLength) {
      return 'Kata sandi minimal $minPasswordLength karakter.';
    }
    if (!hasLetterAndDigit(text)) return 'Kata sandi harus kombinasi huruf & angka.';
    return null;
  }

  static String? confirmPassword(String? value, String password) {
    if (value == null || value.isEmpty) return 'Ulangi kata sandi.';
    if (value != password) return 'Konfirmasi kata sandi tidak sama.';
    return null;
  }

  static bool hasMinLength(String password) => password.length >= minPasswordLength;

  static bool hasLetterAndDigit(String password) =>
      _hasLetter.hasMatch(password) && _hasDigit.hasMatch(password);
}

/// Tingkat kekuatan kata sandi untuk meter 4 segmen di Atur Ulang Kata Sandi.
enum PasswordStrength {
  empty(0, 'belum diisi'),
  weak(1, 'lemah'),
  fair(2, 'sedang'),
  strong(3, 'kuat'),
  veryStrong(4, 'sangat kuat');

  const PasswordStrength(this.score, this.label);

  final int score;
  final String label;

  /// Satu poin untuk tiap syarat: panjang >= 8, huruf & angka,
  /// variasi (huruf besar & kecil, atau simbol), dan panjang >= 16.
  /// Kata sandi di bawah 8 karakter selalu "lemah".
  /// Contoh di Figma: "NutriCare2025!" = kuat (3 dari 4 segmen).
  static PasswordStrength of(String password) {
    if (password.isEmpty) return PasswordStrength.empty;
    if (!AuthValidators.hasMinLength(password)) return PasswordStrength.weak;
    final mixedCase = _hasUpper.hasMatch(password) && _hasLower.hasMatch(password);
    var score = 1;
    if (AuthValidators.hasLetterAndDigit(password)) score++;
    if (mixedCase || _hasSymbol.hasMatch(password)) score++;
    if (password.length >= 16) score++;
    return PasswordStrength.values[score];
  }
}
// -----------------------------------------------------------------------------
