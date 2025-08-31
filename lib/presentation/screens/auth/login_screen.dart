import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart'; // ✅ Added
import 'package:store/bloc/auth/auth_bloc.dart';
import 'package:store/bloc/auth/auth_event.dart';
import 'package:store/bloc/auth/auth_state.dart';
import 'package:store/presentation/widgets/auth/custom_text_field.dart';
import 'package:store/presentation/widgets/auth/custom_button.dart';
import 'package:store/presentation/widgets/auth/custom_divider_with_text.dart';
import 'package:store/presentation/widgets/auth/auth_card.dart';
import 'package:store/presentation/widgets/auth/auth_scaffold.dart';
import 'package:store/routes/app_routes.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  static const _buttonColor = Colors.blue;

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool emailError = false;
  bool passwordError = false;
  bool invalidInput = false;
  bool obscurePassword = true;

  void _validateAndLogin() {
    final input = emailController.text.trim();
    final passwordText = passwordController.text;

    print("📩 User input: $input");
    print("🔑 Password: ${passwordText.isNotEmpty ? "Entered" : "EMPTY"}");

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
      print("✅ Validation passed. Dispatching LoginEvent...");
      context.read<AuthBloc>().add(
        LoginEvent(emailOrPhone: input, password: passwordText),
      );
    } else {
      print(
        "❌ Validation failed: "
        "emailError=$emailError, passwordError=$passwordError, invalidInput=$invalidInput",
      );
    }
  }

 Future<void> _saveCredentials(String token, int userId) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('auth_token', token);
    await prefs.setInt('user_id', userId);
    print('💾 Saved token & userId: token=$token, userId=$userId');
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

    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) async {
        if (state is LoginSuccess) {
          print(
            "🎉 Login success! UserId=${state.user.id}, token=${state.user.token}",
          );
          await _saveCredentials(
            state.user.token,
            state.user.id,
          ); // ✅ Save both
          Navigator.pushReplacementNamed(context, AppRoutes.home);
        } else if (state is AuthError) {
          print("⚠️ Login failed: ${state.message}");
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.message)));
        } else if (state is AuthLoading) {
          print("⏳ Logging in...");
        }
      },

      child: AuthScaffold(
        child: AuthCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Login",
                style: TextStyle(
                  fontSize: 24 * scaleFactor,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 30 * scaleFactor),
              CustomTextField(
                label: "Email or Phone",
                icon: Icons.person_outline,
                scaleFactor: scaleFactor,
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                borderColor:
                    emailError || invalidInput ? Colors.red : Colors.grey,
                errorText:
                    emailError
                        ? "Please enter email or phone"
                        : invalidInput
                        ? "Enter a valid email or 10-digit phone"
                        : null,
              ),
              SizedBox(height: 16 * scaleFactor),
              CustomTextField(
                label: "Password",
                icon: Icons.lock_outline,
                obscureText: obscurePassword,
                suffix: IconButton(
                  icon: Icon(
                    obscurePassword ? Icons.visibility_off : Icons.visibility,
                    size: 22 * scaleFactor,
                  ),
                  onPressed: () {
                    setState(() {
                      obscurePassword = !obscurePassword;
                    });
                    print("👁 Password visibility toggled: $obscurePassword");
                  },
                ),
                scaleFactor: scaleFactor,
                controller: passwordController,
                keyboardType: TextInputType.visiblePassword,
                borderColor: passwordError ? Colors.red : Colors.grey,
                errorText: passwordError ? "Please enter password" : null,
              ),
              SizedBox(height: 7 * scaleFactor),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {
                    print("🔄 Forgot password clicked");
                    Navigator.pushNamed(context, AppRoutes.forgotPassword);
                  },
                  child: Text(
                    "Forgot Password?",
                    style: TextStyle(
                      color: _buttonColor,
                      fontWeight: FontWeight.bold,
                      fontSize: 14 * scaleFactor,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 8 * scaleFactor),
              BlocBuilder<AuthBloc, AuthState>(
                builder: (context, state) {
                  return CustomButton(
                    label: state is AuthLoading ? "Loading..." : "Login",
                    onPressed: state is AuthLoading ? null : _validateAndLogin,
                    color: _buttonColor,
                    scaleFactor: scaleFactor,
                  );
                },
              ),
              SizedBox(height: 25 * scaleFactor),
              CustomDividerWithText(text: "OR", scaleFactor: scaleFactor),
              SizedBox(height: 7 * scaleFactor),
              Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Don't have an account? ",
                      style: TextStyle(fontSize: 14 * scaleFactor),
                    ),
                    TextButton(
                      style: TextButton.styleFrom(
                        padding: EdgeInsets.zero,
                        minimumSize: Size.zero,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      onPressed: () {
                        print("📝 Sign Up clicked");
                        Navigator.pushNamed(context, AppRoutes.signup);
                      },
                      child: Text(
                        "Sign Up",
                        style: TextStyle(
                          color: _buttonColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 14 * scaleFactor,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
