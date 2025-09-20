import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_model.dart'; // import your UserModel

class AuthRepository {
  final String baseUrl = 'http://192.168.1.5:3009/api/auth';

Future<void> requestOtp({required String email}) async {
    print('➡️ Requesting OTP for email: $email');

    final payload = {"email": email};
    print('📤 Request payload: $payload');

    final response = await http.post(
      Uri.parse('$baseUrl/forgot-password/request-otp'), // ✅ Correct endpoint
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(payload),
    );

    print('📥 Response => ${response.statusCode}: ${response.body}');

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      print('✅ OTP requested successfully: ${data['message']}');
    } else {
      final data = jsonDecode(response.body);
      print('❌ OTP request failed: ${data['error'] ?? 'Unknown error'}');
      throw Exception(data['error'] ?? 'Failed to request OTP');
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

  Future<void> saveUser(UserModel user) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('user_id', user.id);
    await prefs.setString('user_name', user.name);
    await prefs.setString('user_email', user.email);
    if (user.phoneNumber != null) {
      await prefs.setString('user_phone', user.phoneNumber!);
    }
    await prefs.setString('user_token', user.token);
  }

  

}
