import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import '../models/titik.dart';

class TitikService {
  late final Dio _dio;

  TitikService() {
    final baseUrl = kIsWeb
        ? 'http://127.0.0.1:8000/api'
        : 'http://10.0.2.2:8000/api';

    _dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: const Duration(seconds: 5),
        receiveTimeout: const Duration(seconds: 5),
      ),
    );
  }

  // GET
  Future<List<Titik>> getAll() async {
    final response = await _dio.get('/titik');
    final data = response.data;
    List<dynamic> list;
    if (data is List) {
      list = data;
    } else if (data is Map && data.containsKey('data')) {
      list = data['data'] as List;
    } else {
      throw Exception('Unexpected response format');
    }
    return list.map((json) => Titik.fromJson(json)).toList();
  }

  // POST
  Future<void> create(Titik titik) async {
    final data = titik.toJson();
    data.remove('no'); // Exclude 'no' for create since it's AUTO_INCREMENT
    await _dio.post('/titik', data: data);
  }

  // PUT
  Future<void> update(int no, Titik titik) async {
    await _dio.put('/titik/$no', data: titik.toJson());
  }

  // DELETE
  Future<void> delete(int no) async {
    await _dio.delete('/titik/$no');
  }
}
