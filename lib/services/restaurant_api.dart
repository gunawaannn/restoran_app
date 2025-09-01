import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:restoran_app/models/restaurant.dart';

class RestaurantApi {
  static const _base = 'https://restaurant-api.dicoding.dev';

  Future<List<RestaurantSummary>> fetchList() async {
    final uri = Uri.parse('$_base/list');
    final res = await http.get(uri);
    if (res.statusCode == 200) {
      final data = jsonDecode(res.body) as Map<String, dynamic>;
      final list = (data['restaurants'] as List);
      return list.map((e) => RestaurantSummary.fromJson(e)).toList();
    }
    throw Exception('Gagal mengambil daftar (${res.statusCode})');
  }

  Future<RestaurantDetail> fetchDetail(String id) async {
    final uri = Uri.parse('$_base/detail/$id');
    final res = await http.get(uri);
    if (res.statusCode == 200) {
      final data = jsonDecode(res.body) as Map<String, dynamic>;
      return RestaurantDetail.fromJson(data['restaurant']);
    }
    throw Exception('Gagal mengambil detail (${res.statusCode})');
  }

  // lib/services/restaurant_api.dart
  Future<List<RestaurantSummary>> search(String q) async {
    final qq = q.trim();
    if (qq.isEmpty) return []; // cepat keluar bila kosong

    final uri = Uri.parse('$_base/search?q=${Uri.encodeQueryComponent(qq)}');
    final res = await http.get(uri);

    if (res.statusCode == 200) {
      final data = jsonDecode(res.body) as Map<String, dynamic>;
      final list = (data['restaurants'] as List);
      return list.map((e) => RestaurantSummary.fromJson(e)).toList();
    }
    throw Exception('Gagal mencari (${res.statusCode})');
  }
}
