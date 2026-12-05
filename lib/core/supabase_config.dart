import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'app_config.dart';

// Nilai --dart-define mengalahkan .env (docs/TASKS/DB-LOCAL.md).
Future<void> initSupabase() async {
  await dotenv.load(fileName: '.env');

  // Mode memory tidak butuh koneksi Supabase sama sekali.
  if (!AppConfig.useSupabase) return;

  final url = AppConfig.supabaseUrlDefine.isNotEmpty
      ? AppConfig.supabaseUrlDefine
      : dotenv.env['SUPABASE_URL']!;
  final key = AppConfig.supabaseKeyDefine.isNotEmpty
      ? AppConfig.supabaseKeyDefine
      : dotenv.env['SUPABASE_PUBLISHABLE_KEY']!;

  await Supabase.initialize(url: url, publishableKey: key);

  // Dibuat oleh M Erfan Zidni NRP 5026241177
  // Login otomatis akun demo dihapus: pengguna masuk lewat layar Login Akun.
  // Untuk Supabase lokal pakai akun demo di supabase/README.md.
  // ---------------------------------------------------------------------------
}

SupabaseClient get supabase => Supabase.instance.client;
