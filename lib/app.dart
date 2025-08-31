import 'package:flutter/material.dart';
import 'package:store/presentation/screens/auth/forgot_password_screen.dart';
import 'package:store/presentation/screens/auth/login_screen.dart';
import 'package:store/presentation/screens/auth/otp_verification_screen.dart';
import 'package:store/presentation/screens/auth/signup_screen.dart';
import 'package:store/presentation/screens/home/home_screen.dart';
import 'package:store/presentation/screens/splash/splash_screen.dart';
import 'routes/app_routes.dart';

class MyEcommerceApp extends StatelessWidget {
  const MyEcommerceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My E-commerce App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Colors.grey[100],
      ),
      initialRoute: AppRoutes.splash, // ✅ Always start with Splash
      routes: {
        AppRoutes.splash: (context) => const SplashScreen(),
        AppRoutes.home: (context) => const HomeScreen(),
        AppRoutes.login: (context) => LoginScreen(),
        AppRoutes.signup: (context) => SignUpScreen(),
        AppRoutes.forgotPassword: (context) => ForgotPasswordScreen(),
        AppRoutes.otpVerification:
            (context) => OtpVerificationScreen(emailOrPhone: ''),
      },
    );
  }
}
