import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/cart_model.dart';

class CartRepository {
  final String baseUrl =
      "http://192.168.1.5:3009/api/cart";

  Future<List<CartModel>> getCartByUserId(int userId) async {
    print('👉 Fetching cart items for userId: $userId');
    final response = await http.get(Uri.parse("$baseUrl/userid/$userId"));
    print('📤 GET $baseUrl/userid/$userId');
    print('📥 Response status: ${response.statusCode}');
    print('📥 Response body: ${response.body}');

    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body);
      print('✅ Loaded ${data.length} cart items');
      return data.map((e) => CartModel.fromJson(e)).toList();
    } else {
      print('❌ Failed to load cart items');
      throw Exception("Failed to load cart items");
    }
  }

  Future<CartModel> addToCart(int userId, int productId, int quantity) async {
    final payload = {
      "userId": userId,
      "productId": productId,
      "quantity": quantity,
    };
    print('👉 Adding to cart: $payload');

    final response = await http.post(
      Uri.parse("$baseUrl/add"),
      headers: {"Content-Type": "application/json"},
      body: json.encode(payload),
    );

    print('📤 POST $baseUrl/add');
    print('📤 Payload: $payload');
    print('📥 Response status: ${response.statusCode}');
    print('📥 Response body: ${response.body}');

    if (response.statusCode == 200 || response.statusCode == 201) {
      print('✅ Added item to cart successfully');
      return CartModel.fromJson(json.decode(response.body));
    } else {
      print('❌ Failed to add item to cart');
      throw Exception("Failed to add item to cart");
    }
  }

  Future<CartModel> updateCartItem(int cartId, int quantity) async {
    final payload = {"quantity": quantity};
    print('👉 Updating cartId $cartId with quantity $quantity');

    final response = await http.put(
      Uri.parse("$baseUrl/update/cardid/$cartId"),
      headers: {"Content-Type": "application/json"},
      body: json.encode(payload),
    );

    print('📤 PUT $baseUrl/update/cardid/$cartId');
    print('📤 Payload: $payload');
    print('📥 Response status: ${response.statusCode}');
    print('📥 Response body: ${response.body}');

    if (response.statusCode == 200) {
      print('✅ Cart item updated successfully');
      return CartModel.fromJson(json.decode(response.body));
    } else {
      print('❌ Failed to update cart item');
      throw Exception("Failed to update cart item");
    }
  }

  Future<void> removeCartItem(int cartId) async {
    print('👉 Removing cartId $cartId from cart');

    final response = await http.delete(
      Uri.parse("$baseUrl/remove/cartid/$cartId"),
    );

    print('📤 DELETE $baseUrl/remove/cartid/$cartId');
    print('📥 Response status: ${response.statusCode}');
    print('📥 Response body: ${response.body}');

    if (response.statusCode == 200) {
      print('✅ Cart item removed successfully');
    } else {
      print('❌ Failed to remove cart item');
      throw Exception("Failed to remove cart item");
    }
  }

  Future<void> clearCart(int userId) async {
    print('👉 Clearing cart for userId $userId');

    final response = await http.delete(
      Uri.parse("$baseUrl/clear/userid/$userId"),
    );

    print('📤 DELETE $baseUrl/clear/userid/$userId');
    print('📥 Response status: ${response.statusCode}');
    print('📥 Response body: ${response.body}');

    if (response.statusCode == 200) {
      print('✅ Cart cleared successfully');
    } else {
      print('❌ Failed to clear cart');
      throw Exception("Failed to clear cart");
    }
  }
}
