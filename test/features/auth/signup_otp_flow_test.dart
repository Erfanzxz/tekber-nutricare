// Dibuat oleh M Erfan Zidni NRP 5026241177
//
// Tes alur Buat Akun Baru -> Kode OTP verifikasi email -> kembali ke Masuk.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nutricare/features/auth/screens/register_screen.dart';
import 'package:nutricare/features/auth/services/auth_service.dart';
import 'package:nutricare/features/auth/services/in_memory_auth_service.dart';

import 'auth_test_helpers.dart';

const _email = 'raka.21@student.its.ac.id';

void main() {
  late FakeAuthService auth;

  setUp(() => auth = FakeAuthService());

  Future<void> openOtpScreen(WidgetTester tester) async {
    useTallPhone(tester);
    await tester.pumpWidget(
      buildTestApp(home: launcherFor(const RegisterScreen()), auth: auth),
    );
    await tapAndSettle(tester, find.text('buka layar'));
    await tester.enterText(find.byType(TextFormField).at(0), 'Raka Adiputra');
    await tester.enterText(find.byType(TextFormField).at(1), _email);
    await tester.enterText(find.byType(TextFormField).at(2), '5026241001');
    await tester.enterText(find.byType(TextFormField).at(3), 'Nutri2025');
    await tester.enterText(find.byType(TextFormField).at(4), 'Nutri2025');
    await tapAndSettle(tester, find.byType(Checkbox));
    await tapAndSettle(tester, find.widgetWithText(FilledButton, 'Daftar'));
  }

  Finder verifyButton() => find.widgetWithText(FilledButton, 'Verifikasi');

  testWidgets('kode kosong ditolak sebelum menghubungi server', (tester) async {
    await openOtpScreen(tester);

    await tapAndSettle(tester, verifyButton());

    expect(find.text('Masukkan 6 digit kode OTP.'), findsOneWidget);
    expect(auth.calls.where((call) => call.startsWith('verifySignupCode')), isEmpty);
  });

  testWidgets('kode benar memverifikasi email dan kembali ke halaman pertama', (tester) async {
    await openOtpScreen(tester);

    await tester.enterText(find.byType(TextField), '123456');
    await tapAndSettle(tester, verifyButton());

    expect(auth.calls.last, 'verifySignupCode:$_email:123456');
    expect(find.text('Verifikasi Email'), findsNothing);
    expect(find.text('buka layar'), findsOneWidget);
    expect(find.text('Email terverifikasi. Silakan masuk.'), findsOneWidget);
  });

  testWidgets('kode salah menampilkan pesan dan tetap di layar OTP', (tester) async {
    await openOtpScreen(tester);
    auth.failWith = 'Kode OTP salah atau sudah kedaluwarsa. Minta kode baru lalu coba lagi.';

    await tester.enterText(find.byType(TextField), '000000');
    await tapAndSettle(tester, verifyButton());

    expect(find.textContaining('Kode OTP salah'), findsOneWidget);
    expect(find.text('Verifikasi Email'), findsOneWidget);
  });

  testWidgets('kirim ulang kode aktif setelah 60 detik', (tester) async {
    await openOtpScreen(tester);

    final resend = find.ancestor(
      of: find.textContaining('Kirim ulang kode'),
      matching: find.byType(TextButton),
    );
    expect(tester.widget<TextButton>(resend).onPressed, isNull);

    await tester.pump(const Duration(seconds: 61));
    await tapAndSettle(tester, find.text('Kirim ulang kode'));

    expect(auth.calls.last, 'resendSignupCode:$_email');
    expect(find.textContaining('Kirim ulang kode dalam'), findsOneWidget);
  });

  test('mode demo: daftar meminta kode, kode demo diterima, kode lain ditolak', () async {
    final service = InMemoryAuthService();

    final needsCode = await service.signUp(
      namaLengkap: 'Raka Adiputra',
      email: _email,
      nrp: '5026241001',
      password: 'Nutri2025',
    );

    expect(needsCode, isTrue);
    await expectLater(
      service.verifySignupCode(email: _email, code: '000000'),
      throwsA(isA<AuthFailure>()),
    );
    await service.verifySignupCode(email: _email, code: InMemoryAuthService.demoOtp);
  });
}
// -----------------------------------------------------------------------------
