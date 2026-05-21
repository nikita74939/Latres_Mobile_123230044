import 'dart:convert';
import 'package:http/http.dart' as http;
import '../model/show_model.dart';

// Service bertugas mengambil data dari API, supaya controller tidak langsung memanggil HTTP.
class ShowService {
  // Base URL API TVMaze yang menyediakan data TV show.
  static const String _baseUrl = 'https://api.tvmaze.com';

  // Mengambil daftar show dari endpoint /shows.
  Future<List<ShowModel>> fetchShows() async {
    // http.get mengirim request GET ke API.
    final response = await http.get(Uri.parse('$_baseUrl/shows'));

    // Status 200 berarti request berhasil.
    if (response.statusCode == 200) {
      // response.body masih berupa String JSON, jadi perlu di-decode.
      final List<dynamic> data = jsonDecode(response.body);

      // Setiap item JSON diubah menjadi ShowModel.
      return data.map((json) => ShowModel.fromJson(json)).toList();
    } else {
      // Error dilempar agar controller bisa menampilkan pesan gagal.
      throw Exception('Gagal memuat data shows');
    }
  }

  // Mengambil detail satu show berdasarkan id.
  Future<ShowModel> fetchShowDetail(int id) async {
    final response = await http.get(Uri.parse('$_baseUrl/shows/$id'));
    if (response.statusCode == 200) {
      // Detail endpoint mengembalikan satu object JSON, bukan list.
      return ShowModel.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Gagal memuat detail show');
    }
  }
}
