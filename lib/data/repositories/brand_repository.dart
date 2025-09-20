import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:store/data/models/brand_model.dart';
import 'package:store/data/models/product_model.dart';

class BrandRepository {
  final String baseUrl = "http://192.168.1.5:3009/api/brand";

  /// Fetch all brands
  Future<List<Brand>> getAllBrands() async {
    print("➡️ Fetching all brands...");
    final response = await http.get(Uri.parse("$baseUrl/"));
    print("⬅️ Status: ${response.statusCode}");
    print("⬅️ Response: ${response.body}");

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.map((e) => Brand.fromJson(e)).toList();
    } else {
      throw Exception("Failed to load brands");
    }
  }

  /// Fetch a single brand by ID
  Future<Brand> getBrandById(int id) async {
    print("➡️ Fetching brand by ID: $id");
    final response = await http.get(Uri.parse("$baseUrl/$id"));
    print("⬅️ Status: ${response.statusCode}");
    print("⬅️ Response: ${response.body}");

    if (response.statusCode == 200) {
      return Brand.fromJson(jsonDecode(response.body));
    } else {
      throw Exception("Failed to load brand");
    }
  }

  /// Create a new brand
  Future<Brand> createBrand(Map<String, dynamic> body) async {
    print("➡️ Creating brand with body: $body");
    final response = await http.post(
      Uri.parse(baseUrl),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(body),
    );
    print("⬅️ Status: ${response.statusCode}");
    print("⬅️ Response: ${response.body}");

    if (response.statusCode == 200 || response.statusCode == 201) {
      return Brand.fromJson(jsonDecode(response.body));
    } else {
      throw Exception("Failed to create brand");
    }
  }

  /// Update an existing brand
  Future<Brand> updateBrand(int id, Map<String, dynamic> body) async {
    print("➡️ Updating brand ID: $id with body: $body");
    final response = await http.put(
      Uri.parse("$baseUrl/$id"),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(body),
    );
    print("⬅️ Status: ${response.statusCode}");
    print("⬅️ Response: ${response.body}");

    if (response.statusCode == 200) {
      return Brand.fromJson(jsonDecode(response.body));
    } else {
      throw Exception("Failed to update brand");
    }
  }

  /// Delete a brand by ID
  Future<void> deleteBrand(int id) async {
    print("➡️ Deleting brand ID: $id");
    final response = await http.delete(Uri.parse("$baseUrl/$id"));
    print("⬅️ Status: ${response.statusCode}");
    print("⬅️ Response: ${response.body}");

    if (response.statusCode != 200) {
      throw Exception("Failed to delete brand");
    }
  }

  /// Fetch all products under a brand
  Future<List<Product>> getProductsByBrand(int id) async {
    final response = await http.get(Uri.parse("$baseUrl/brandid/$id"));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      if (data is List) {
        return data.map((e) => Product.fromJson(e)).toList();
      } else if (data is Map && data.containsKey("error")) {
        print("⚠️ API says no products for brand $id");
        return [];
      } else {
        throw Exception("Unexpected response format");
      }
    } else if (response.statusCode == 404) {
      print("⚠️ No products found for brand $id (404)");
      return [];
    } else {
      throw Exception(
        "Failed to load products for brand (status ${response.statusCode})",
      );
    }
  }

}
