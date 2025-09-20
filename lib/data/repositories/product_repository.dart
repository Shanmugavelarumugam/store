import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:store/data/models/product_model.dart';

class ProductRepository {
  final String baseUrl = "http://192.168.1.5:3009/api/product";

  // Common method to handle GET requests
  Future<dynamic> _getRequest(String url) async {
    print('🌐 GET $url');
    try {
      final response = await http.get(Uri.parse(url));
      print('📤 Response status code: ${response.statusCode}');

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        print('❌ Request failed: ${response.body}');
        throw Exception('Failed request: $url');
      }
    } catch (e) {
      print('❌ Exception in request [$url]: $e');
      rethrow;
    }
  }

  // Fetch all products
  Future<List<Product>> fetchAllProducts() async {
    final data = await _getRequest(baseUrl);
    if (data is List) {
      print('✅ Fetched ${data.length} products');
      if (data.isNotEmpty) print('📌 First product: ${data[0]}');
      return data.map((json) => Product.fromJson(json)).toList();
    } else {
      throw Exception('Unexpected response format for all products');
    }
  }

  // Fetch product by ID
  Future<Product> fetchProductById(int id) async {
    final url = '$baseUrl/$id';
    final data = await _getRequest(url);
    if (data is Map<String, dynamic>) {
      print('✅ Product details: $data');
      return Product.fromJson(data);
    } else {
      throw Exception('Unexpected response format for product $id');
    }
  }

  // Fetch top viewed products
  Future<List<Product>> fetchTopViewed() async {
    final url = '$baseUrl/top/viewed';
    final data = await _getRequest(url);
    if (data is List) {
      print('✅ Fetched ${data.length} top viewed products');
      if (data.isNotEmpty) print('📌 First top viewed: ${data[0]}');
      return data.map((json) => Product.fromJson(json)).toList();
    } else {
      throw Exception('Unexpected response format for top viewed products');
    }
  }

  // Fetch top selling products
  Future<List<Product>> fetchTopSelling() async {
    final url = '$baseUrl/top/selling';
    final data = await _getRequest(url);
    if (data is List) {
      print('✅ Fetched ${data.length} top selling products');
      if (data.isNotEmpty) print('📌 First top selling: ${data[0]}');
      return data.map((json) => Product.fromJson(json)).toList();
    } else {
      throw Exception('Unexpected response format for top selling products');
    }
  }

  // Fetch similar products
  Future<List<Product>> fetchSimilarProducts(int productId) async {
    final url = '$baseUrl/similar/productId/$productId';
    final data = await _getRequest(url);
    if (data is List) {
      print('✅ Fetched ${data.length} similar products');
      return data.map((json) => Product.fromJson(json)).toList();
    } else {
      throw Exception('Unexpected response format for similar products');
    }
  }

  Future<List<Product>> getProductsByCategory({
    required String category,
    String? subCategory,
  }) async {
    final queryParams = {
      "category": category,
      if (subCategory != null) "subcategory": subCategory,
    };

    final uri = Uri.parse(
      "$baseUrl/category/filter",
    ).replace(queryParameters: queryParams);

    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.map((e) => Product.fromJson(e)).toList();
    } else {
      throw Exception("Failed to load products by category");
    }
  }

  Future<List<Product>> getProductsBySubCategory(String subCategory) async {
    final uri = Uri.parse(
      "$baseUrl/subcategory/filter",
    ).replace(queryParameters: {"subcategory": subCategory});

    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.map((e) => Product.fromJson(e)).toList();
    } else {
      throw Exception("Failed to load products by subcategory");
    }
  }

}
