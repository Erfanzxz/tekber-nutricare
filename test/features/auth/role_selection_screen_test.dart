// Dibuat oleh M Erfan Zidni NRP 5026241177
//
// Tes layar Pilih Peran Akun.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nutricare/features/auth/screens/role_selection_screen.dart';

import 'auth_test_helpers.dart';

void main() {
  late FakeAuthService auth;

  setUp(() => auth = FakeAuthService());

  Future<void> openRoleSelection(WidgetTester tester) async {
    useTallPhone(tester);
    await tester.pumpWidget(
      buildTestApp(home: launcherFor(const RoleSelectionScreen()), auth: auth),
    );
    await tapAndSettle(tester, find.text('buka layar'));
  }

  testWidgets('Mahasiswa terpilih di awal, bisa pindah ke Ahli Gizi', (tester) async {
    await openRoleSelection(tester);

    expect(find.text('Pilih peran akun'), findsOneWidget);
    expect(find.widgetWithText(FilledButton, 'Masuk sebagai mahasiswa'), findsOneWidget);

    await tapAndSettle(tester, find.text('Ahli Gizi mitra'));

    expect(find.widgetWithText(FilledButton, 'Masuk sebagai Ahli Gizi'), findsOneWidget);
  });

  testWidgets('Mahasiswa lanjut ke Biodata', (tester) async {
    await openRoleSelection(tester);

    await tapAndSettle(tester, find.widgetWithText(FilledButton, 'Masuk sebagai mahasiswa'));

    expect(find.text('/biodata'), findsOneWidget);
    expect(auth.calls, isEmpty);
  });

  testWidgets('Ahli Gizi keluar sesi lalu ke Login Ahli Gizi', (tester) async {
    await openRoleSelection(tester);

    await tapAndSettle(tester, find.text('Ahli Gizi mitra'));
    await tapAndSettle(tester, find.widgetWithText(FilledButton, 'Masuk sebagai Ahli Gizi'));

    expect(auth.calls, contains('signOut'));
    expect(find.text('/ahli-gizi/masuk'), findsOneWidget);
  });

  testWidgets('tombol kembali keluar dari akun', (tester) async {
    await openRoleSelection(tester);

    final navigator = tester.state<NavigatorState>(find.byType(Navigator));
    navigator.pop();
    await tester.pumpAndSettle();

    expect(find.text('buka layar'), findsOneWidget);
    expect(auth.calls, ['signOut']);
  });
}
// -----------------------------------------------------------------------------
