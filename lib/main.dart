import 'package:flutter/material.dart';
import 'core/supabase_config.dart';
// Dibuat oleh M Erfan Zidni NRP 5026241177
import 'package:provider/provider.dart';
import 'core/app_routes.dart';
import 'core/theme.dart';
import 'features/auth/providers/auth_provider.dart';
import 'features/auth/screens/login_screen.dart';
import 'features/auth/services/auth_service.dart';
// -----------------------------------------------------------------------------

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initSupabase();
  // Dibuat oleh M Erfan Zidni NRP 5026241177
  // AuthProvider dipasang di atas NutriCareApp supaya semua layar bisa memakainya
  // (materi W4: ChangeNotifierProvider ditaruh setinggi yang diperlukan).
  runApp(
    ChangeNotifierProvider(
      create: (_) => AuthProvider(AuthService()),
      child: const NutriCareApp(),
    ),
  );
  // ---------------------------------------------------------------------------
}

class NutriCareApp extends StatelessWidget {
  const NutriCareApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Dibuat oleh M Erfan Zidni NRP 5026241177
    // Tema Material 3 NutriCare (lib/core/theme.dart). Halaman awal sementara
    // Login Akun sampai Splash Screen (Intermezzo) selesai dibuat.
    const theme = MaterialTheme(nutriTextTheme);
    return MaterialApp(
      title: 'NutriCare',
      debugShowCheckedModeBanner: false,
      theme: theme.light(),
      themeMode: ThemeMode.light,
      home: const LoginScreen(),
      // Daftarkan layar tim di sini, contoh:
      // AppRoutes.biodata: (_) => const BiodataScreen(),
      routes: const <String, WidgetBuilder>{},
      onUnknownRoute: AppRoutes.onUnknownRoute,
    );
    // -------------------------------------------------------------------------
  }
}
