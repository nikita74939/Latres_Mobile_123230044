import 'package:hive/hive.dart';

part 'show_model.g.dart';

@HiveType(typeId: 0)
class ShowModel extends HiveObject {
  @HiveField(0)
  final int id;

  @HiveField(1)
  final String name;

  @HiveField(2)
  final String? image;

  @HiveField(3)
  final double? rating;

  @HiveField(4)
  final List<String> genres;

  @HiveField(5)
  final String? summary;

  @HiveField(6)
  final String? status;

  @HiveField(7)
  final String? premiered;

  @HiveField(8)
  final String? language;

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

  factory ShowModel.fromJson(Map<String, dynamic> json) {
    return ShowModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      image: json['image'] != null ? json['image']['medium'] : null,
      rating: json['rating'] != null && json['rating']['average'] != null
          ? (json['rating']['average'] as num).toDouble()
          : null,
      genres: json['genres'] != null
          ? List<String>.from(json['genres'])
          : [],
      summary: json['summary'],
      status: json['status'],
      premiered: json['premiered'],
      language: json['language'],
    );
  }
}
