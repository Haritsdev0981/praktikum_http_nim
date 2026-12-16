import 'dart:convert';
import 'package:http/http.dart' as http;
import 'models/photo.dart';

class ApiService {
  static const String _baseUrl = 'https://picsum.photos';

  Future<List<Photo>> fetchPhotos({int page = 1, int limit = 30}) async {
    // endpoint: https://picsum.photos/v2/list?page=1&limit=30
    final uri = Uri.parse('$_baseUrl/v2/list?page=$page&limit=$limit');

    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body) as List<dynamic>;

      return data
          .map((json) => Photo.fromJson(json as Map<String, dynamic>))
          .toList();
    } else {
      throw Exception(
        'Gagal mengambil data. Kode status: ${response.statusCode}',
      );
    }
  }
}
