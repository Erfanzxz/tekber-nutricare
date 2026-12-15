// Dibuat oleh Fauzan Azura NRP 5026241161
//
// Model 1 baris di tabel `food_diary` (lihat supabase/migrations).
class FoodDiaryEntry {
  final int? id;
  final String namaMakanan;
  final String waktuMakan; // 'Sarapan', 'Makan Siang', 'Makan Malam'
  final DateTime tanggal;
  final double porsi;
  final double kalori;
  final double karboG;
  final double proteinG;
  final double lemakG;

  FoodDiaryEntry({
    this.id,
    required this.namaMakanan,
    required this.waktuMakan,
    required this.tanggal,
    this.porsi = 1,
    required this.kalori,
    this.karboG = 0,
    this.proteinG = 0,
    this.lemakG = 0,
  });

  // Untuk membaca data dari Supabase nanti.
  factory FoodDiaryEntry.fromMap(Map<String, dynamic> map) {
    return FoodDiaryEntry(
      id: map['id'] as int?,
      namaMakanan: map['nama_makanan'] as String,
      waktuMakan: map['waktu_makan'] as String,
      tanggal: DateTime.parse(map['tanggal'] as String),
      porsi: (map['porsi'] as num).toDouble(),
      kalori: (map['kalori'] as num).toDouble(),
      karboG: (map['karbo_g'] as num).toDouble(),
      proteinG: (map['protein_g'] as num).toDouble(),
      lemakG: (map['lemak_g'] as num).toDouble(),
    );
  }
}
