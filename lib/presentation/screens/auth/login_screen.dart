import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:store/bloc/auth/auth_bloc.dart';
import 'package:store/bloc/auth/auth_event.dart';
import 'package:store/bloc/auth/auth_state.dart';
import 'package:store/data/models/user_model.dart';
import 'package:store/routes/app_routes.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // Modern color palette
  static const Color primaryColor = Color(0xFF6A5AE0);
  static const Color accentColor = Color(0xFF8B78FF);
  static const Color backgroundColor = Color(0xFFF8FAFC);
  static const Color surfaceColor = Colors.white;
  static const Color textPrimary = Color(0xFF1E293B);
  static const Color textSecondary = Color(0xFF64748B);
  static const Color errorColor = Color(0xFFFF4757);
  static const Color successColor = Color(0xFF5EC9A9);

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool emailError = false;
  bool passwordError = false;
  bool invalidInput = false;
  bool obscurePassword = true;

  void _validateAndLogin() {
    final input = emailController.text.trim();
    final passwordText = passwordController.text;

    setState(() {
      emailError = input.isEmpty;
      passwordError = passwordText.isEmpty;

      final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w]{2,4}$');
      final phoneRegex = RegExp(r'^\d{10}$');
      invalidInput =
          input.isNotEmpty &&
          !emailRegex.hasMatch(input) &&
          !phoneRegex.hasMatch(input);
    });

    if (!emailError && !passwordError && !invalidInput) {
      context.read<AuthBloc>().add(
        LoginEvent(emailOrPhone: input, password: passwordText),
      );
    }
  }

  Future<void> _saveCredentials(UserModel user) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('auth_token', user.token);
    await prefs.setInt('user_id', user.id);
    await prefs.setString('user_name', user.name);
    await prefs.setString('user_email', user.email);
    if (user.phoneNumber != null) {
      await prefs.setString('user_phone', user.phoneNumber!);
    }
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final scaleFactor = size.width / 390;
    final isSmallScreen = size.width < 350;

    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) async {
        if (state is LoginSuccess) {
          await _saveCredentials(state.user);
          Navigator.pushReplacementNamed(context, AppRoutes.home);
        } else if (state is AuthError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
              backgroundColor: errorColor,
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          );
        }
      },
      child: Scaffold(
        backgroundColor: backgroundColor,
        body: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: isSmallScreen ? 20 : 32,
              vertical: 16,
            ),
            child: Column(
              children: [
                // Header section
                _buildHeader(scaleFactor, isSmallScreen),
                SizedBox(height: 32 * scaleFactor),

                // Login form
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(isSmallScreen ? 24 : 32),
                  decoration: BoxDecoration(
                    color: surfaceColor,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.08),
                        blurRadius: 24,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Welcome Back",
                        style: TextStyle(
                          fontSize: (isSmallScreen ? 24 : 28) * scaleFactor,
                          fontWeight: FontWeight.w700,
                          color: textPrimary,
                        ),
                      ),
                      SizedBox(height: 8 * scaleFactor),
                      Text(
                        "Sign in to your account",
                        style: TextStyle(
                          fontSize: 14 * scaleFactor,
                          color: textSecondary,
                        ),
                      ),
                      SizedBox(height: 32 * scaleFactor),

                      // Email/Phone field
                      _buildEmailField(scaleFactor, isSmallScreen),
                      SizedBox(height: 20 * scaleFactor),

                      // Password field
                      _buildPasswordField(scaleFactor, isSmallScreen),
                      SizedBox(height: 16 * scaleFactor),

                      // Forgot password
                      _buildForgotPassword(scaleFactor),
                      SizedBox(height: 24 * scaleFactor),

                      // Login button
                      _buildLoginButton(scaleFactor),
                      SizedBox(height: 32 * scaleFactor),

                      // Divider
                      _buildDivider(scaleFactor),
                      SizedBox(height: 24 * scaleFactor),

                      // Sign up prompt
                      _buildSignUpPrompt(scaleFactor),
                    ],
                  ),
                ),

                // Social login options
                SizedBox(height: 32 * scaleFactor),
                _buildSocialLoginOptions(scaleFactor),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(double scaleFactor, bool isSmallScreen) {
    return Column(
      children: [
        // App logo/icon
        Container(
          width: isSmallScreen ? 80 : 100,
          height: isSmallScreen ? 80 : 100,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [primaryColor, accentColor],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: primaryColor.withOpacity(0.3),
                blurRadius: 15,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Icon(
            Icons.book_rounded,
            size: isSmallScreen ? 40 : 48,
            color: Colors.white,
          ),
        ),
        SizedBox(height: 16 * scaleFactor),
        Text(
          "Store",
          style: TextStyle(
            fontSize: (isSmallScreen ? 28 : 32) * scaleFactor,
            fontWeight: FontWeight.w800,
            color: textPrimary,
            letterSpacing: -0.5,
          ),
        ),
        SizedBox(height: 4 * scaleFactor),
        Text(
          "Your literary journey begins here",
          style: TextStyle(fontSize: 14 * scaleFactor, color: textSecondary),
        ),
      ],
    );
  }

  Widget _buildEmailField(double scaleFactor, bool isSmallScreen) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Email or Phone",
          style: TextStyle(
            fontSize: 14 * scaleFactor,
            fontWeight: FontWeight.w600,
            color: textPrimary,
          ),
        ),
        SizedBox(height: 8 * scaleFactor),
        Container(
          decoration: BoxDecoration(
            color: const Color(0xFFF8FAFC),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color:
                  emailError || invalidInput
                      ? errorColor
                      : const Color(0xFFE2E8F0),
              width: 1.5,
            ),
          ),
          child: TextField(
            controller: emailController,
            keyboardType: TextInputType.emailAddress,
            style: TextStyle(
              fontSize: 16 * scaleFactor,
              color: textPrimary,
              fontWeight: FontWeight.w500,
            ),
            decoration: InputDecoration(
              contentPadding: EdgeInsets.symmetric(
                horizontal: 16,
                vertical: isSmallScreen ? 14 : 16,
              ),
              hintText: "Enter your email or phone",
              hintStyle: TextStyle(
                fontSize: 14 * scaleFactor,
                color: textSecondary,
              ),
              border: InputBorder.none,
              prefixIcon: Icon(
                Icons.email_outlined,
                color: textSecondary,
                size: 22 * scaleFactor,
              ),
            ),
            onChanged: (value) {
              if (emailError || invalidInput) {
                setState(() {
                  emailError = false;
                  invalidInput = false;
                });
              }
            },
          ),
        ),
        if (emailError || invalidInput)
          Padding(
            padding: EdgeInsets.only(top: 8 * scaleFactor),
            child: Text(
              emailError
                  ? "Please enter email or phone"
                  : "Enter a valid email or 10-digit phone",
              style: TextStyle(
                fontSize: 12 * scaleFactor,
                color: errorColor,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildPasswordField(double scaleFactor, bool isSmallScreen) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Password",
          style: TextStyle(
            fontSize: 14 * scaleFactor,
            fontWeight: FontWeight.w600,
            color: textPrimary,
          ),
        ),
        SizedBox(height: 8 * scaleFactor),
        Container(
          decoration: BoxDecoration(
            color: const Color(0xFFF8FAFC),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: passwordError ? errorColor : const Color(0xFFE2E8F0),
              width: 1.5,
            ),
          ),
          child: TextField(
            controller: passwordController,
            obscureText: obscurePassword,
            style: TextStyle(
              fontSize: 16 * scaleFactor,
              color: textPrimary,
              fontWeight: FontWeight.w500,
            ),
            decoration: InputDecoration(
              contentPadding: EdgeInsets.symmetric(
                horizontal: 16,
                vertical: isSmallScreen ? 14 : 16,
              ),
              hintText: "Enter your password",
              hintStyle: TextStyle(
                fontSize: 14 * scaleFactor,
                color: textSecondary,
              ),
              border: InputBorder.none,
              prefixIcon: Icon(
                Icons.lock_outlined,
                color: textSecondary,
                size: 22 * scaleFactor,
              ),
              suffixIcon: IconButton(
                icon: Icon(
                  obscurePassword ? Icons.visibility_off : Icons.visibility,
                  color: textSecondary,
                  size: 20 * scaleFactor,
                ),
                onPressed: () {
                  setState(() {
                    obscurePassword = !obscurePassword;
                  });
                },
              ),
            ),
            onChanged: (value) {
              if (passwordError) {
                setState(() {
                  passwordError = false;
                });
              }
            },
          ),
        ),
        if (passwordError)
          Padding(
            padding: EdgeInsets.only(top: 8 * scaleFactor),
            child: Text(
              "Please enter password",
              style: TextStyle(
                fontSize: 12 * scaleFactor,
                color: errorColor,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildForgotPassword(double scaleFactor) {
    return Align(
      alignment: Alignment.centerRight,
      child: TextButton(
        onPressed: () {
          Navigator.pushNamed(context, AppRoutes.forgotPassword);
        },
        style: TextButton.styleFrom(
          padding: EdgeInsets.zero,
          minimumSize: Size.zero,
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        ),
        child: Text(
          "Forgot Password?",
          style: TextStyle(
            color: primaryColor,
            fontWeight: FontWeight.w600,
            fontSize: 14 * scaleFactor,
          ),
        ),
      ),
    );
  }

  Widget _buildLoginButton(double scaleFactor) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        return SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: state is AuthLoading ? null : _validateAndLogin,
            style: ElevatedButton.styleFrom(
              backgroundColor: primaryColor,
              foregroundColor: Colors.white,
              padding: EdgeInsets.symmetric(
                vertical: 16 * scaleFactor,
                horizontal: 24,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              elevation: 0,
              shadowColor: Colors.transparent,
            ),
            child:
                state is AuthLoading
                    ? SizedBox(
                      width: 20 * scaleFactor,
                      height: 20 * scaleFactor,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation(Colors.white),
                      ),
                    )
                    : Text(
                      "Login",
                      style: TextStyle(
                        fontSize: 16 * scaleFactor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
          ),
        );
      },
    );
  }

  Widget _buildDivider(double scaleFactor) {
    return Row(
      children: [
        Expanded(
          child: Divider(
            color: const Color(0xFFE2E8F0),
            thickness: 1,
            height: 1,
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16 * scaleFactor),
          child: Text(
            "OR",
            style: TextStyle(
              fontSize: 14 * scaleFactor,
              color: textSecondary,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        Expanded(
          child: Divider(
            color: const Color(0xFFE2E8F0),
            thickness: 1,
            height: 1,
          ),
        ),
      ],
    );
  }

  Widget _buildSignUpPrompt(double scaleFactor) {
    return Center(
      child: RichText(
        text: TextSpan(
          style: TextStyle(fontSize: 14 * scaleFactor, color: textSecondary),
          children: [
            TextSpan(text: "Don't have an account? "),
            WidgetSpan(
              child: GestureDetector(
                onTap: () {
                  Navigator.pushNamed(context, AppRoutes.signup);
                },
                child: Text(
                  "Sign Up",
                  style: TextStyle(
                    color: primaryColor,
                    fontWeight: FontWeight.w700,
                    fontSize: 14 * scaleFactor,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSocialLoginOptions(double scaleFactor) {
    return Column(
      children: [
        Text(
          "Continue with social",
          style: TextStyle(
            fontSize: 14 * scaleFactor,
            color: textSecondary,
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: 16 * scaleFactor),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Google login button
            _buildSocialButton(
              icon: Icons.g_mobiledata_outlined,
              color: const Color(0xFFDB4437),
              scaleFactor: scaleFactor,
            ),
            SizedBox(width: 16 * scaleFactor),
            // Facebook login button
            _buildSocialButton(
              icon: Icons.facebook,
              color: const Color(0xFF4267B2),
              scaleFactor: scaleFactor,
            ),
            SizedBox(width: 16 * scaleFactor),
            // Apple login button
            _buildSocialButton(
              icon: Icons.apple,
              color: Colors.black,
              scaleFactor: scaleFactor,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSocialButton({
    required IconData icon,
    required Color color,
    required double scaleFactor,
  }) {
    return Container(
      width: 50 * scaleFactor,
      height: 50 * scaleFactor,
      decoration: BoxDecoration(
        color: surfaceColor,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: IconButton(
        icon: Icon(icon, color: color, size: 24 * scaleFactor),
        onPressed: () {
          // Handle social login
        },
      ),
    );
  }
}
