import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/photo.dart';

class PhotoService {
  PhotoService({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;

  Future<List<Photo>> fetchPhotos({int page = 1, int limit = 20}) async {
    final uri = Uri.https('picsum.photos', '/v2/list', {
      'page': '$page',
      'limit': '$limit',
    });

    final response = await _client.get(uri).timeout(const Duration(seconds: 15));

    if (response.statusCode != 200) {
      throw Exception('Server returned ${response.statusCode}');
    }

    final data = jsonDecode(response.body) as List<dynamic>;
    return data.map((e) => Photo.fromJson(e as Map<String, dynamic>)).toList();
  }
}
