import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/user_model.dart'; // import your UserModel

class AuthRepository {
  final String baseUrl = 'http://192.168.1.5:3009/api/auth';

  Future<void> requestOtp({required String email}) async {
    print('➡️ Requesting OTP for email: $email');

    final payload = {"email": email};
    print('📤 Request payload: $payload');

    final response = await http.post(
      Uri.parse('$baseUrl/request-otp'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(payload),
    );

    print('📥 Response => ${response.statusCode}: ${response.body}');

    if (response.statusCode != 200) {
      print('❌ OTP request failed');
      throw Exception('❌ Failed to request OTP');
    } else {
      print('✅ OTP requested successfully for $email');
    }
  }

  Future<void> register({
    required String name,
    required String email,
    required String password,
    required String phoneNumber,
    required String otp,
  }) async {
    final payload = {
      "name": name,
      "email": email,
      "password": password,
      "phoneNumber": phoneNumber,
      "otp": otp,
    };
    print('➡️ Register payload: $payload');

    final response = await http.post(
      Uri.parse('$baseUrl/register'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(payload),
    );

    print('📥 Response => ${response.statusCode}: ${response.body}');

    if (response.statusCode != 200 && response.statusCode != 201) {
      print('❌ Registration failed for $email');
      throw Exception('❌ Failed to register');
    } else {
      print('✅ Registration successful for $email');
    }
  }

  Future<UserModel> login({
    required String emailOrPhone,
    required String password,
  }) async {
    final payload = {"email": emailOrPhone, "password": password};
    print('➡️ Login payload: $payload');

    final response = await http.post(
      Uri.parse('$baseUrl/login'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(payload),
    );

    print('📥 Login Response => ${response.statusCode}: ${response.body}');

    if (response.statusCode != 200) {
      final data = jsonDecode(response.body);
      print('❌ Login failed: ${data['message']}');
      throw Exception(data['message'] ?? '❌ Failed to login');
    }

    final data = jsonDecode(response.body);
    final userJson = data['user'] as Map<String, dynamic>;
    final token = data['token'] as String;

    print('✅ Login successful');
    print('👤 User => $userJson');
    print('🔑 Token => $token');

    return UserModel.fromJson(userJson, token);
  }
}
