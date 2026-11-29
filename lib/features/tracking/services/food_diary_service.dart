import '../../../core/supabase_config.dart';
import '../models/food_diary_entry.dart';

// Semua akses tabel `food_diary` di Supabase lewat class ini.
class FoodDiaryService {
  // Ambil semua makanan milik user pada tanggal tertentu.
  Future<List<FoodDiaryEntry>> getEntries(int userId, DateTime tanggal) async {
    final data = await supabase
        .from('food_diary')
        .select()
        .eq('user_id', userId)
        .eq('tanggal', formatTanggal(tanggal))
        .order('id');

    return data.map((row) => FoodDiaryEntry.fromMap(row)).toList();
  }

  // DateTime -> "2026-11-29" (format kolom `date` di database)
  String formatTanggal(DateTime tanggal) {
    return tanggal.toIso8601String().substring(0, 10);
  }
}
