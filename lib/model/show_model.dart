import 'package:hive/hive.dart';

// Menghubungkan file model ini dengan file adapter hasil generate Hive.
part 'show_model.g.dart';

// typeId harus unik untuk setiap model Hive dalam satu aplikasi.
@HiveType(typeId: 0)
// ShowModel merepresentasikan satu data TV show dari API TVMaze dan penyimpanan Hive.
class ShowModel extends HiveObject {
  // Field Hive bernomor 0 untuk menyimpan ID show.
  @HiveField(0)
  final int id;

  // Field Hive bernomor 1 untuk menyimpan nama show.
  @HiveField(1)
  final String name;

  // URL gambar poster, dibuat nullable karena API tidak selalu menyediakan gambar.
  @HiveField(2)
  final String? image;

  // Rating rata-rata show, nullable karena beberapa show belum punya rating.
  @HiveField(3)
  final double? rating;

  // Daftar genre show, misalnya Drama, Comedy, Action.
  @HiveField(4)
  final List<String> genres;

  // Ringkasan show dari API, biasanya masih berisi tag HTML.
  @HiveField(5)
  final String? summary;

  // Status show, contohnya Running atau Ended.
  @HiveField(6)
  final String? status;

  // Tanggal pertama kali tayang.
  @HiveField(7)
  final String? premiered;

  // Bahasa utama show.
  @HiveField(8)
  final String? language;

  // Constructor untuk membuat objek ShowModel secara manual.
  ShowModel({
    required this.id,
    required this.name,
    this.image,
    this.rating,
    required this.genres,
    this.summary,
    this.status,
    this.premiered,
    this.language,
  });

  // Factory ini mengubah JSON dari TVMaze API menjadi objek ShowModel.
  factory ShowModel.fromJson(Map<String, dynamic> json) {
    return ShowModel(
      // Operator ?? dipakai sebagai nilai default jika data API null.
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      // API TVMaze menyimpan gambar di dalam object image, lalu mengambil versi medium.
      image: json['image'] != null ? json['image']['medium'] : null,
      // Rating average bertipe num, lalu dikonversi ke double agar cocok dengan model.
      rating: json['rating'] != null && json['rating']['average'] != null
          ? (json['rating']['average'] as num).toDouble()
          : null,
      // Mengubah list dynamic dari JSON menjadi List<String>.
      genres: json['genres'] != null ? List<String>.from(json['genres']) : [],
      summary: json['summary'],
      status: json['status'],
      premiered: json['premiered'],
      language: json['language'],
    );
  }
}
