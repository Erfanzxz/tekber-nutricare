// Dibuat oleh M Erfan Zidni NRP 5026241177
//
// Tes layar Login Akun.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nutricare/features/auth/screens/login_screen.dart';

import 'auth_test_helpers.dart';

void main() {
  late FakeAuthService auth;

  setUp(() => auth = FakeAuthService());

  Future<void> openLogin(WidgetTester tester) async {
    useTallPhone(tester);
    await tester.pumpWidget(buildTestApp(home: const LoginScreen(), auth: auth));
  }

  Finder loginButton() => find.widgetWithText(FilledButton, 'Masuk');

  testWidgets('menampilkan isi layar Masuk', (tester) async {
    await openLogin(tester);

    expect(find.text('Selamat datang kembali'), findsOneWidget);
    expect(find.text('Email / Username'), findsOneWidget);
    expect(find.text('Kata sandi'), findsOneWidget);
    expect(find.text('Masuk dengan akun myITS SSO'), findsOneWidget);
    expect(find.text('Daftar akun baru'), findsOneWidget);
  });

  testWidgets('form kosong menampilkan pesan validasi tanpa memanggil Supabase', (tester) async {
    await openLogin(tester);

    await tapAndSettle(tester, loginButton());

    expect(find.text('Email wajib diisi.'), findsOneWidget);
    expect(find.text('Kata sandi wajib diisi.'), findsOneWidget);
    expect(auth.calls, isEmpty);
  });

  testWidgets('login berhasil membuka Pilih Peran Akun', (tester) async {
    await openLogin(tester);

    await tester.enterText(find.byType(TextFormField).at(0), 'raka.21@student.its.ac.id');
    await tester.enterText(find.byType(TextFormField).at(1), 'Nutri2025');
    await tapAndSettle(tester, loginButton());

    expect(auth.calls, ['signIn:raka.21@student.its.ac.id']);
    expect(find.text('Pilih peran akun'), findsOneWidget);
  });

  testWidgets('login gagal menampilkan pesan error', (tester) async {
    await openLogin(tester);
    auth.failWith = 'Email atau kata sandi salah.';

    await tester.enterText(find.byType(TextFormField).at(0), 'raka.21@student.its.ac.id');
    await tester.enterText(find.byType(TextFormField).at(1), 'salah123');
    await tapAndSettle(tester, loginButton());

    expect(find.text('Email atau kata sandi salah.'), findsOneWidget);
    expect(find.text('Pilih peran akun'), findsNothing);
  });

  testWidgets('tautan membuka Lupa Password dan Daftar akun', (tester) async {
    await openLogin(tester);

    await tapAndSettle(tester, find.text('Lupa kata sandi?'));
    expect(find.text('Lupa Password'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();

    await tapAndSettle(tester, find.text('Daftar akun baru'));
    expect(find.text('Daftar akun mahasiswa'), findsOneWidget);
  });

  testWidgets('Masuk sebagai Ahli Gizi membuka route milik tim', (tester) async {
    await openLogin(tester);

    await tapAndSettle(tester, find.text('Masuk sebagai Ahli Gizi'));

    expect(find.text('Halaman ini sedang dikerjakan'), findsOneWidget);
    expect(find.text('/ahli-gizi/masuk'), findsOneWidget);
  });
}
// -----------------------------------------------------------------------------
