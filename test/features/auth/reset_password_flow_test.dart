// Dibuat oleh M Erfan Zidni NRP 5026241177
//
// Tes alur Lupa Password -> Kode OTP -> Atur Ulang Kata Sandi.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nutricare/features/auth/screens/forgot_password_screen.dart';

import 'auth_test_helpers.dart';

const _email = 'raka.21@student.its.ac.id';

void main() {
  late FakeAuthService auth;

  setUp(() => auth = FakeAuthService());

  Future<void> openOtpScreen(WidgetTester tester) async {
    useTallPhone(tester);
    await tester.pumpWidget(
      buildTestApp(home: launcherFor(const ForgotPasswordScreen()), auth: auth),
    );
    await tapAndSettle(tester, find.text('buka layar'));
    await tester.enterText(find.byType(TextFormField), _email);
    await tapAndSettle(tester, find.widgetWithText(FilledButton, 'Continue'));
  }

  Finder otpButton() => find.widgetWithText(FilledButton, 'Masukkan kode OTP');

  testWidgets('Lupa Password menolak email kosong', (tester) async {
    useTallPhone(tester);
    await tester.pumpWidget(buildTestApp(home: const ForgotPasswordScreen(), auth: auth));

    await tapAndSettle(tester, find.widgetWithText(FilledButton, 'Continue'));

    expect(find.text('Email wajib diisi.'), findsOneWidget);
    expect(auth.calls, isEmpty);
  });

  testWidgets('alur lengkap sampai kembali ke halaman pertama', (tester) async {
    await openOtpScreen(tester);

    expect(auth.calls, ['sendResetCode:$_email']);
    expect(find.text('Menunggu Kode OTP'), findsOneWidget);
    expect(find.text(_email), findsOneWidget);

    await tapAndSettle(tester, otpButton());
    expect(find.text('Masukkan 6 digit kode OTP.'), findsOneWidget);

    await tester.enterText(find.byType(TextField), '123456');
    await tapAndSettle(tester, otpButton());

    expect(auth.calls.last, 'verifyResetCode:$_email:123456');
    expect(find.text('Buat kata sandi baru'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField).at(0), 'abc');
    await tester.pump();
    expect(find.text('Kekuatan sandi: lemah'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField).at(0), 'Nutri2025');
    await tester.pump();
    expect(find.text('Kekuatan sandi: kuat'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField).at(1), 'Nutri2025');
    await tapAndSettle(tester, find.widgetWithText(FilledButton, 'Simpan kata sandi'));

    expect(auth.calls, [
      'sendResetCode:$_email',
      'verifyResetCode:$_email:123456',
      'updatePassword',
      'signOut',
    ]);
    expect(find.text('buka layar'), findsOneWidget);
    expect(find.textContaining('Kata sandi berhasil diubah'), findsOneWidget);
  });

  testWidgets('kode OTP salah menampilkan pesan dan tetap di halaman OTP', (tester) async {
    await openOtpScreen(tester);
    auth.failWith = 'Kode OTP salah atau sudah kedaluwarsa. Minta kode baru lalu coba lagi.';

    await tester.enterText(find.byType(TextField), '000000');
    await tapAndSettle(tester, otpButton());

    expect(find.textContaining('Kode OTP salah'), findsOneWidget);
    expect(find.text('Menunggu Kode OTP'), findsOneWidget);
  });

  testWidgets('kirim ulang kode aktif setelah 60 detik', (tester) async {
    await openOtpScreen(tester);

    final resend = find.ancestor(
      of: find.textContaining('Kirim ulang kode'),
      matching: find.byType(TextButton),
    );
    expect(tester.widget<TextButton>(resend).onPressed, isNull);

    await tester.pump(const Duration(seconds: 61));
    expect(find.text('Kirim ulang kode'), findsOneWidget);

    await tapAndSettle(tester, find.text('Kirim ulang kode'));

    expect(auth.calls, ['sendResetCode:$_email', 'sendResetCode:$_email']);
    expect(find.textContaining('Kirim ulang kode dalam'), findsOneWidget);
  });
}
// -----------------------------------------------------------------------------
