import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:store/data/models/review_model.dart';

class ReviewRepository {
  final String baseUrl = "http://192.168.1.5:3009/api/review";

  Future<List<Review>> getReviewsByProduct(int productId) async {
    print("Fetching reviews for productId: $productId");
    final response = await http.get(Uri.parse('$baseUrl/product/$productId'));
    print("Response status: ${response.statusCode}");
    if (response.statusCode == 200) {
      final data = json.decode(response.body)['reviews'] as List;
      print("Fetched ${data.length} reviews");
      return data.map((json) => Review.fromJson(json)).toList();
    } else {
      print("Error fetching reviews: ${response.body}");
      throw Exception('Failed to fetch reviews');
    }
  }

  Future<List<Review>> getReviewsByUser(int userId) async {
    print("Fetching reviews for userId: $userId");
    final response = await http.get(Uri.parse('$baseUrl/user/$userId'));
    print("Response status: ${response.statusCode}");
    if (response.statusCode == 200) {
      final data = json.decode(response.body) as List;
      print("Fetched ${data.length} reviews for user");
      return data.map((json) => Review.fromJson(json)).toList();
    } else {
      print("Error fetching user reviews: ${response.body}");
      throw Exception('Failed to fetch reviews');
    }
  }

  Future<Review> postReview(Review review) async {
    print("Posting review: ${review.toJson()}");
    final response = await http.post(
      Uri.parse(baseUrl),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(review.toJson()),
    );
    print("Response status: ${response.statusCode}");
    if (response.statusCode == 200 || response.statusCode == 201) {
      final data = json.decode(response.body)['review'];
      print("Review posted successfully: $data");
      return Review.fromJson(data);
    } else {
      print("Error posting review: ${response.body}");
      throw Exception('Failed to post review');
    }
  }

  Future<Review> updateReview(Review review) async {
    print("Updating review id=${review.id}");
    final response = await http.put(
      Uri.parse('$baseUrl/${review.id}'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(review.toJson()),
    );
    print("Response status: ${response.statusCode}");
    if (response.statusCode == 200) {
      final data = json.decode(response.body)['review'];
      print("Review updated successfully: $data");
      return Review.fromJson(data);
    } else {
      print("Error updating review: ${response.body}");
      throw Exception('Failed to update review');
    }
  }

  Future<void> deleteReview(int reviewId) async {
    print("Deleting review id=$reviewId");
    final response = await http.delete(Uri.parse('$baseUrl/$reviewId'));
    print("Response status: ${response.statusCode}");
    if (response.statusCode != 200) {
      print("Error deleting review: ${response.body}");
      throw Exception('Failed to delete review');
    } else {
      print("Review deleted successfully");
    }
  }

  Future<double> getAverageRating(int productId) async {
    print("Fetching average rating for productId: $productId");
    final response = await http.get(
      Uri.parse('$baseUrl/product/$productId/average'),
    );
    print("Response status: ${response.statusCode}");
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final average = double.parse(data['averageRating'].toString());
      print("Average rating fetched: $average");
      return average;
    } else {
      print("Error fetching average rating: ${response.body}");
      throw Exception('Failed to fetch average rating');
    }
  }
}
