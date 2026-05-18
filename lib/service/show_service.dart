import 'dart:convert';
import 'package:http/http.dart' as http;
import '../model/show_model.dart';

class ShowService {
  static const String _baseUrl = 'https://api.tvmaze.com';

  Future<List<ShowModel>> fetchShows() async {
    final response = await http.get(Uri.parse('$_baseUrl/shows'));
    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => ShowModel.fromJson(json)).toList();
    } else {
      throw Exception('Gagal memuat data shows');
    }
  }

  Future<ShowModel> fetchShowDetail(int id) async {
    final response = await http.get(Uri.parse('$_baseUrl/shows/$id'));
    if (response.statusCode == 200) {
      return ShowModel.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Gagal memuat detail show');
    }
  }
}
