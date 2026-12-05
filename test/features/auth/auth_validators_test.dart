// Dibuat oleh M Erfan Zidni NRP 5026241177
//
// Tes validasi form autentikasi dan tingkat kekuatan kata sandi.
import 'package:flutter_test/flutter_test.dart';
import 'package:nutricare/features/auth/utils/auth_validators.dart';

void main() {
  group('loginEmail', () {
    test('menerima email', () {
      expect(AuthValidators.loginEmail('raka.21@student.its.ac.id'), isNull);
    });

    test('menolak kosong dan NRP dengan penjelasan', () {
      expect(AuthValidators.loginEmail('  '), 'Email wajib diisi.');
      expect(AuthValidators.loginEmail('5026241001'), contains('NRP belum tersedia'));
    });

    test('menolak format salah', () {
      expect(AuthValidators.loginEmail('raka@its'), 'Format email tidak valid.');
    });
  });

  group('itsEmail', () {
    test('menerima domain its.ac.id dan subdomainnya', () {
      expect(AuthValidators.itsEmail('raka.21@student.its.ac.id'), isNull);
      expect(AuthValidators.itsEmail('dosen@its.ac.id'), isNull);
    });

    test('menolak email di luar ITS', () {
      expect(AuthValidators.itsEmail('raka@gmail.com'), contains('its.ac.id'));
      expect(AuthValidators.itsEmail('raka@fakeits.ac.id'), contains('its.ac.id'));
    });
  });

  test('nrp harus 10 digit angka', () {
    expect(AuthValidators.nrp('5026241001'), isNull);
    expect(AuthValidators.nrp(''), 'NRP wajib diisi.');
    expect(AuthValidators.nrp('50262410'), 'NRP terdiri dari 10 digit.');
    expect(AuthValidators.nrp('50262410ab'), 'NRP hanya berisi angka.');
  });

  test('kata sandi baru minimal 8 karakter, huruf dan angka', () {
    expect(AuthValidators.newPassword('Nutri2025'), isNull);
    expect(AuthValidators.newPassword('abc12'), 'Kata sandi minimal 8 karakter.');
    expect(AuthValidators.newPassword('abcdefgh'), 'Kata sandi harus kombinasi huruf & angka.');
  });

  test('konfirmasi kata sandi harus sama', () {
    expect(AuthValidators.confirmPassword('Nutri2025', 'Nutri2025'), isNull);
    expect(AuthValidators.confirmPassword('Nutri2024', 'Nutri2025'), 'Konfirmasi kata sandi tidak sama.');
  });

  test('tingkat kekuatan kata sandi', () {
    expect(PasswordStrength.of(''), PasswordStrength.empty);
    expect(PasswordStrength.of('Ab1!'), PasswordStrength.weak);
    expect(PasswordStrength.of('abcdefgh'), PasswordStrength.weak);
    expect(PasswordStrength.of('abcdefg1'), PasswordStrength.fair);
    expect(PasswordStrength.of('Nutri2025'), PasswordStrength.strong);
    expect(PasswordStrength.of('NutriCare2025!'), PasswordStrength.strong);
    expect(PasswordStrength.of('NutriCare2025!Sehat'), PasswordStrength.veryStrong);
  });
}
// -----------------------------------------------------------------------------
