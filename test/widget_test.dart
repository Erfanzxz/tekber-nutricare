import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nutricare/main.dart';
// Dibuat oleh M Erfan Zidni NRP 5026241177
import 'package:nutricare/features/auth/providers/auth_provider.dart';
import 'package:provider/provider.dart';

import 'features/auth/auth_test_helpers.dart';
// -----------------------------------------------------------------------------

void main() {
  testWidgets('NutriCareApp renders', (tester) async {
    // Dibuat oleh M Erfan Zidni NRP 5026241177
    // NutriCareApp sekarang butuh AuthProvider di atasnya (lihat lib/main.dart),
    // dan halaman awalnya adalah Login Akun.
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => AuthProvider(FakeAuthService()),
        child: const NutriCareApp(),
      ),
    );
    expect(find.text('Selamat datang kembali'), findsOneWidget);
    // -------------------------------------------------------------------------
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
