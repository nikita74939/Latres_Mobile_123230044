// GENERATED CODE - DO NOT MODIFY BY HAND
// File ini dibuat oleh hive_generator dari anotasi di show_model.dart.
// Jika struktur model berubah, jalankan build_runner untuk membuat ulang file ini.

part of 'show_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class ShowModelAdapter extends TypeAdapter<ShowModel> {
  @override
  // typeId harus sama dengan @HiveType(typeId: 0) di ShowModel.
  final int typeId = 0;

  @override
  // Membaca data biner dari Hive lalu mengubahnya kembali menjadi ShowModel.
  ShowModel read(BinaryReader reader) {
    // Jumlah field yang tersimpan di dalam object Hive.
    final numOfFields = reader.readByte();
    // Map fields menyimpan pasangan nomor field dan nilai field.
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    // Membentuk ShowModel sesuai urutan @HiveField di show_model.dart.
    return ShowModel(
      id: fields[0] as int,
      name: fields[1] as String,
      image: fields[2] as String?,
      rating: fields[3] as double?,
      genres: (fields[4] as List).cast<String>(),
      summary: fields[5] as String?,
      status: fields[6] as String?,
      premiered: fields[7] as String?,
      language: fields[8] as String?,
    );
  }

  @override
  // Menulis objek ShowModel menjadi data biner agar bisa disimpan Hive.
  void write(BinaryWriter writer, ShowModel obj) {
    writer
      // Ada 9 field yang akan disimpan: index 0 sampai 8.
      ..writeByte(9)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.image)
      ..writeByte(3)
      ..write(obj.rating)
      ..writeByte(4)
      ..write(obj.genres)
      ..writeByte(5)
      ..write(obj.summary)
      ..writeByte(6)
      ..write(obj.status)
      ..writeByte(7)
      ..write(obj.premiered)
      ..writeByte(8)
      ..write(obj.language);
  }

  @override
  // hashCode menggunakan typeId agar adapter bisa dibandingkan oleh Hive.
  int get hashCode => typeId.hashCode;

  @override
  // Dua adapter dianggap sama jika memiliki typeId yang sama.
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ShowModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
