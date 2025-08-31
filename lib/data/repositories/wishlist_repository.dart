import 'dart:convert';
import 'package:http/http.dart' as http;

class WishlistRepository {
  final String baseUrl = "http://192.168.1.5:3009/api/wishlist";

  /// Add a product to wishlist
  Future<Map<String, dynamic>> addToWishlist(int userId, int productId) async {
    print("📤 [POST] Add to Wishlist → $baseUrl");
    print("Payload: {userId: $userId, productId: $productId}");

    final response = await http.post(
      Uri.parse(baseUrl),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"userId": userId, "productId": productId}),
    );

    print("📥 Response [${response.statusCode}]: ${response.body}");

    if (response.statusCode == 200 || response.statusCode == 201) {
      return jsonDecode(response.body);
    } else {
      throw Exception("❌ Failed to add to wishlist");
    }
  }

  /// Remove a product from wishlist
  Future<Map<String, dynamic>> removeFromWishlist(
    int userId,
    int productId,
  ) async {
    final url = "$baseUrl/userid/$userId/productid/$productId";
    print("📤 [DELETE] Remove from Wishlist → $url");

    final response = await http.delete(Uri.parse(url));
    print("📥 Response [${response.statusCode}]: ${response.body}");

    final body = jsonDecode(response.body);
    if (response.statusCode == 200) {
      return body; // success message
    } else if (body["message"] != null) {
      print("⚠️ ${body["message"]}");
      return body;
    } else {
      throw Exception("❌ Failed to remove product");
    }
  }

  /// Fetch wishlist for a user
  Future<List<Map<String, dynamic>>> getWishlistByUserId(int userId) async {
    final url = "$baseUrl/userid/$userId";
    print("📤 [GET] Fetch Wishlist → $url");

    final response = await http.get(Uri.parse(url));
    print("📥 Response [${response.statusCode}]: ${response.body}");

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return List<Map<String, dynamic>>.from(data);
    } else {
      throw Exception("❌ Failed to fetch wishlist");
    }
  }

  /// Toggle wishlist: add if not exists, remove if exists
  Future<void> toggleWishlist(int userId, int productId) async {
    try {
      final wishlist = await getWishlistByUserId(userId);

      final alreadyInWishlist = wishlist.any((item) {
        return item["productId"] == productId ||
            (item["product"] != null && item["product"]["id"] == productId);
      });

      if (alreadyInWishlist) {
        await removeFromWishlist(userId, productId);
        print("🗑️ Product $productId removed from wishlist");
      } else {
        await addToWishlist(userId, productId);
        print("❤️ Product $productId added to wishlist");
      }
    } catch (e) {
      print("❌ Error toggling wishlist: $e");
      rethrow;
    }
  }

  /// Clear wishlist for a user
  Future<void> clearWishlist(int userId) async {
    final url = "$baseUrl/clear/userid/$userId";
    print("📤 [DELETE] Clear Wishlist → $url");

    final response = await http.delete(Uri.parse(url));
    print("📥 Response [${response.statusCode}]: ${response.body}");

    if (response.statusCode == 200) {
      print("✅ Wishlist cleared");
    } else {
      throw Exception("❌ Failed to clear wishlist");
    }
  }
}
