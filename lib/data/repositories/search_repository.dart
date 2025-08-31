import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:store/data/models/search_model.dart';

class SearchRepository {
  final String baseUrl;

  SearchRepository({this.baseUrl = 'http://192.168.1.5:3009/api/searchbar'});

  Future<List<SearchProduct>> searchProducts(String query, int userId) async {
    final uri = Uri.parse('$baseUrl/products?q=$query&userId=$userId');
    final res = await http.get(uri);

    if (res.statusCode == 200) {
      final data = json.decode(res.body);
      return (data['results'] as List)
          .map((e) => SearchProduct.fromJson(e))
          .toList();
    } else {
      throw Exception('Failed to load products');
    }
  }

  Future<List<SearchHistoryItem>> getUserHistory(int userId) async {
    final uri = Uri.parse('$baseUrl/history');
    final res = await http.post(
      uri,
      headers: {'Content-Type': 'application/json'},
      body: json.encode({'userId': userId}),
    );

    if (res.statusCode == 200) {
      final data = json.decode(res.body);
      return (data['history'] as List)
          .map((e) => SearchHistoryItem.fromJson(e))
          .toList();
    } else {
      throw Exception('Failed to load history');
    }
  }
}
