import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:store/routes/app_routes.dart';
import 'package:store/bloc/auth/auth_bloc.dart';
import 'package:store/bloc/auth/auth_event.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateAfterSplash();
  }

  Future<void> _navigateAfterSplash() async {
    await Future.delayed(const Duration(seconds: 2));

    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('auth_token');
    final userId = prefs.getInt('user_id');

    // Debug prints
    print('SplashScreen -> userId: $userId, token: $token');

    // If token & userId exist, restore session and go Home
    if (userId != null && token != null && token.isNotEmpty) {
      context.read<AuthBloc>().add(
        RestoreSessionEvent(token: token, userId: userId),
      );

      Navigator.pushReplacementNamed(context, AppRoutes.home);

      // Validate token in background
      final isValid = await _validateTokenAndUser(token, userId);
      if (!isValid) {
        print("⚠️ Token invalid in background. Consider logging out.");
        // Optionally, trigger logout:
        // context.read<AuthBloc>().add(LogoutEvent());
      } else {
        print("✅ Token validated in background successfully.");
      }
      return;
    }

    // Otherwise, navigate to Login
    print("No valid token found. Navigating to Login.");
    Navigator.pushReplacementNamed(context, AppRoutes.login);
  }

  Future<bool> _validateTokenAndUser(String token, int userId) async {
    try {
      print("🔍 Validating token with backend...");
      final tokenResponse = await http.get(
        Uri.parse('http://192.168.1.5:3009/api/auth/validate-token'),
        headers: {'Authorization': 'Bearer $token'},
      );

      if (tokenResponse.statusCode != 200) return false;

      final tokenData = jsonDecode(tokenResponse.body);
      if (tokenData['valid'] != true) return false;

      print("🔍 Validating user existence...");
      final userResponse = await http.get(
        Uri.parse('http://192.168.1.5:3009/api/users/$userId'),
      );

      if (userResponse.statusCode != 200) return false;

      print("✅ Token and user are valid");
      return true;
    } catch (e) {
      print("❌ Validation exception: $e");
      return false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: const Color(0xFFF2FEFE),
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                'assets/logo/Free.png',
                height: screenHeight * 0.35,
                fit: BoxFit.contain,
              ),
              const SizedBox(height: 40),
              const CircularProgressIndicator(),
            ],
          ),
        ),
      ),
    );
  }
}
