// Dibuat oleh M Erfan Zidni NRP 5026241177
//
// Alat bantu tes fitur autentikasi: AuthService palsu (tanpa internet) dan
// pembungkus MaterialApp + AuthProvider seperti di lib/main.dart.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nutricare/core/app_routes.dart';
import 'package:nutricare/core/theme.dart';
import 'package:nutricare/features/auth/providers/auth_provider.dart';
import 'package:nutricare/features/auth/services/auth_service.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Mencatat setiap panggilan, dan melempar [failWith] jika diisi.
class FakeAuthService implements AuthService {
  final calls = <String>[];
  String? failWith;

  /// Hasil signUp: true = Supabase mengirim kode OTP dan pengguna harus memasukkannya.
  bool signUpNeedsVerification = true;

  @override
  SupabaseClient? get client => null;

  Future<void> _record(String call) async {
    calls.add(call);
    final message = failWith;
    if (message != null) throw AuthFailure(message);
  }

  @override
  Future<void> signIn({required String email, required String password}) =>
      _record('signIn:$email');

  @override
  Future<bool> signUp({
    required String namaLengkap,
    required String email,
    required String nrp,
    required String password,
  }) async {
    await _record('signUp:$namaLengkap:$email:$nrp');
    return signUpNeedsVerification;
  }

  @override
  Future<void> verifySignupCode({required String email, required String code}) =>
      _record('verifySignupCode:$email:$code');

  @override
  Future<void> resendSignupCode(String email) => _record('resendSignupCode:$email');

  @override
  Future<void> sendResetCode(String email) => _record('sendResetCode:$email');

  @override
  Future<void> verifyResetCode({required String email, required String code}) =>
      _record('verifyResetCode:$email:$code');

  @override
  Future<void> updatePassword(String newPassword) => _record('updatePassword');

  @override
  Future<void> signOut() => _record('signOut');
}

Widget buildTestApp({required Widget home, required FakeAuthService auth}) {
  return ChangeNotifierProvider(
    create: (_) => AuthProvider(auth),
    child: MaterialApp(
      theme: buildAppTheme(),
      home: home,
      onUnknownRoute: AppRoutes.onUnknownRoute,
    ),
  );
}

/// Halaman awal sederhana yang membuka [screen], untuk menguji tombol kembali
/// dan navigasi "kembali ke halaman pertama".
Widget launcherFor(Widget screen) {
  return Builder(
    builder: (context) => Scaffold(
      body: Center(
        child: TextButton(
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute<void>(builder: (_) => screen),
          ),
          child: const Text('buka layar'),
        ),
      ),
    ),
  );
}

/// Layar setinggi ponsel yang cukup panjang agar seluruh isi form terlihat.
void useTallPhone(WidgetTester tester) {
  tester.view.physicalSize = const Size(390, 1600);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);
}

Future<void> tapAndSettle(WidgetTester tester, Finder finder) async {
  await tester.ensureVisible(finder);
  await tester.pumpAndSettle();
  await tester.tap(finder);
  await tester.pumpAndSettle();
}
// -----------------------------------------------------------------------------
