// Dibuat oleh M Erfan Zidni NRP 5026241177
//
// Tes layar Buat Akun Baru.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nutricare/features/auth/screens/register_screen.dart';

import 'auth_test_helpers.dart';

void main() {
  late FakeAuthService auth;

  setUp(() => auth = FakeAuthService());

  Future<void> openRegister(WidgetTester tester) async {
    useTallPhone(tester);
    await tester.pumpWidget(
      buildTestApp(home: launcherFor(const RegisterScreen()), auth: auth),
    );
    await tapAndSettle(tester, find.text('buka layar'));
  }

  Finder field(int index) => find.byType(TextFormField).at(index);
  Finder submitButton() => find.widgetWithText(FilledButton, 'Daftar');

  Future<void> fillValidForm(WidgetTester tester, {String email = 'raka.21@student.its.ac.id'}) async {
    await tester.enterText(field(0), 'Raka Adiputra');
    await tester.enterText(field(1), email);
    await tester.enterText(field(2), '5026241001');
    await tester.enterText(field(3), 'Nutri2025');
    await tester.enterText(field(4), 'Nutri2025');
  }

  testWidgets('form kosong menampilkan semua pesan validasi', (tester) async {
    await openRegister(tester);

    await tapAndSettle(tester, submitButton());

    expect(find.text('Nama lengkap wajib diisi.'), findsOneWidget);
    expect(find.text('Email ITS wajib diisi.'), findsOneWidget);
    expect(find.text('NRP wajib diisi.'), findsOneWidget);
    expect(find.text('Kata sandi wajib diisi.'), findsOneWidget);
    expect(find.textContaining('Centang persetujuan'), findsOneWidget);
    expect(auth.calls, isEmpty);
  });

  testWidgets('email non-ITS dan konfirmasi berbeda ditolak', (tester) async {
    await openRegister(tester);

    await fillValidForm(tester, email: 'raka@gmail.com');
    await tester.enterText(field(4), 'Nutri2024');
    await tapAndSettle(tester, submitButton());

    expect(find.textContaining('berakhiran its.ac.id'), findsOneWidget);
    expect(find.text('Konfirmasi kata sandi tidak sama.'), findsOneWidget);
    expect(auth.calls, isEmpty);
  });

  testWidgets('pendaftaran berhasil membuka layar kode OTP verifikasi', (tester) async {
    await openRegister(tester);

    await fillValidForm(tester);
    await tapAndSettle(tester, find.byType(Checkbox));
    await tapAndSettle(tester, submitButton());

    expect(auth.calls, ['signUp:Raka Adiputra:raka.21@student.its.ac.id:5026241001']);
    expect(find.text('Daftar akun mahasiswa'), findsNothing);
    expect(find.text('Verifikasi Email'), findsOneWidget);
    expect(find.text('raka.21@student.its.ac.id'), findsOneWidget);
  });

  testWidgets('tanpa verifikasi email kembali ke halaman sebelumnya', (tester) async {
    await openRegister(tester);
    auth.signUpNeedsVerification = false;

    await fillValidForm(tester);
    await tapAndSettle(tester, find.byType(Checkbox));
    await tapAndSettle(tester, submitButton());

    expect(find.text('Daftar akun mahasiswa'), findsNothing);
    expect(find.text('buka layar'), findsOneWidget);
    expect(find.textContaining('Akun berhasil dibuat'), findsOneWidget);
  });

  testWidgets('email terdaftar menampilkan pesan dan tetap di form', (tester) async {
    await openRegister(tester);
    auth.failWith = 'Email ini sudah terdaftar. Silakan masuk atau gunakan Lupa kata sandi.';

    await fillValidForm(tester);
    await tapAndSettle(tester, find.byType(Checkbox));
    await tapAndSettle(tester, submitButton());

    expect(find.textContaining('sudah terdaftar'), findsOneWidget);
    expect(find.text('Daftar akun mahasiswa'), findsOneWidget);
  });
}
// -----------------------------------------------------------------------------
