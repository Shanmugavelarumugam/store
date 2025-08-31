import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:store/presentation/widgets/auth/auth_scaffold.dart';
import 'package:store/presentation/widgets/auth/auth_card.dart';
import 'package:store/presentation/widgets/auth/auth_title.dart';
import 'package:store/presentation/widgets/auth/custom_text_field.dart';
import 'package:store/presentation/widgets/auth/custom_button.dart';
import 'package:store/presentation/widgets/auth/custom_divider_with_text.dart';
import 'package:store/routes/app_routes.dart';
import 'package:store/bloc/auth/auth_bloc.dart';
import 'package:store/bloc/auth/auth_event.dart';
import 'package:store/bloc/auth/auth_state.dart';
import 'dart:async';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  static const _buttonColor = Colors.blue;

  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final emailController = TextEditingController();
  final otpController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  bool showOtpField = false;
  bool showVerifyButton = false;
  bool isSendingOtp = false;
  bool obscurePassword = true;
  bool obscureConfirmPassword = true;

  bool nameError = false;
  bool phoneError = false;
  bool emailError = false;
  bool passwordError = false;
  bool confirmPasswordError = false;
  bool otpError = false;
  bool emailNotVerified = false;

  Timer? otpTimer;
  int otpCooldown = 0; // seconds

  @override
  void initState() {
    super.initState();
    emailController.addListener(() {
      final hasEmail = emailController.text.trim().isNotEmpty;
      if (hasEmail != showVerifyButton) {
        setState(() {
          showVerifyButton = hasEmail;
          isSendingOtp = false;
          showOtpField = false;
          emailNotVerified = false;
          otpError = false;
        });
        print(
          '🔹 Email changed, showVerifyButton=$showVerifyButton, reset OTP state',
        );
      }
    });
  }

  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    emailController.dispose();
    otpController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    otpTimer?.cancel();
    super.dispose();
  }

  void startOtpCooldown() {
    otpCooldown = 30; // 30 seconds cooldown
    otpTimer?.cancel();
    otpTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (otpCooldown <= 0) {
        timer.cancel();
        setState(() {});
        print('🔹 OTP cooldown finished');
      } else {
        setState(() => otpCooldown--);
      }
    });
  }

  void _onSignUpPressed() {
    setState(() {
      nameError = nameController.text.isEmpty;
      phoneError = phoneController.text.isEmpty;
      emailError = emailController.text.isEmpty;
      passwordError = passwordController.text.isEmpty;
      confirmPasswordError =
          passwordController.text.isNotEmpty &&
          confirmPasswordController.text != passwordController.text;
      otpError = showOtpField && otpController.text.isEmpty;
      if (!showOtpField) emailNotVerified = true;
    });

    print(
      '🔹 Validation => nameError: $nameError, phoneError: $phoneError, emailError: $emailError, passwordError: $passwordError, confirmPasswordError: $confirmPasswordError, otpError: $otpError, emailNotVerified: $emailNotVerified',
    );

    if (nameError ||
        phoneError ||
        emailError ||
        passwordError ||
        confirmPasswordError ||
        otpError ||
        emailNotVerified) {
      print('❌ SignUp blocked due to validation errors');
      return;
    }

    print('➡️ Triggering RegisterEvent');
    context.read<AuthBloc>().add(
      RegisterEvent(
        name: nameController.text.trim(),
        email: emailController.text.trim(),
        password: passwordController.text,
        phoneNumber: phoneController.text.trim(),
        otp: otpController.text.trim(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final scaleFactor = size.width / 390;

    return AuthScaffold(
      child: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          print('🔹 AuthBloc state changed: $state');

          if (state is OtpRequestedSuccess) {
            print('✅ OTP requested successfully');
            setState(() {
              showOtpField = true;
              isSendingOtp = false;
              emailNotVerified = false;
              otpError = false;
            });
            startOtpCooldown();
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("OTP sent. Check your email.")),
            );
          }

          if (state is RegisterSuccess) {
            print('✅ Registration successful, navigating to login');
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("Registration successful")),
            );
            Navigator.pushReplacementNamed(context, AppRoutes.login);
          }

          if (state is AuthError) {
            setState(() => isSendingOtp = false);
            print('❌ AuthError: ${state.message}');
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message)));
          }
        },
        builder: (context, state) {
          final isLoading = state is AuthLoading;

          return SingleChildScrollView(
            padding: EdgeInsets.all(16 * scaleFactor),
            child: AuthCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AuthTitle(title: "Sign Up", scaleFactor: scaleFactor),
                  SizedBox(height: 30 * scaleFactor),
                  CustomTextField(
                    label: "Full Name",
                    icon: Icons.person_outline,
                    scaleFactor: scaleFactor,
                    controller: nameController,
                    borderColor: nameError ? Colors.red : Colors.grey,
                    errorText: nameError ? "Please enter your name" : null,
                  ),
                  SizedBox(height: 16 * scaleFactor),
                  CustomTextField(
                    label: "Phone Number",
                    icon: Icons.phone_outlined,
                    scaleFactor: scaleFactor,
                    controller: phoneController,
                    keyboardType: TextInputType.phone,
                    borderColor: phoneError ? Colors.red : Colors.grey,
                    errorText:
                        phoneError ? "Please enter your phone number" : null,
                  ),
                  SizedBox(height: 16 * scaleFactor),
                  CustomTextField(
                    label: "Email",
                    icon: Icons.email_outlined,
                    scaleFactor: scaleFactor,
                    controller: emailController,
                    keyboardType: TextInputType.emailAddress,
                    borderColor:
                        emailError || emailNotVerified
                            ? Colors.red
                            : Colors.grey,
                    errorText:
                        emailError
                            ? "Please enter your email"
                            : emailNotVerified
                            ? "Please verify your email"
                            : null,
                    suffix:
                        showVerifyButton
                            ? TextButton(
                              onPressed:
                                  isSendingOtp || otpCooldown > 0 || isLoading
                                      ? null
                                      : () {
                                        print(
                                          '➡️ Sending OTP for email: ${emailController.text.trim()}',
                                        );
                                        setState(() => isSendingOtp = true);
                                        context.read<AuthBloc>().add(
                                          RequestOtpEvent(
                                            email: emailController.text.trim(),
                                          ),
                                        );
                                      },
                              child: Text(
                                isSendingOtp
                                    ? "Sending..."
                                    : otpCooldown > 0
                                    ? "Retry in $otpCooldown s"
                                    : "Verify",
                                style: TextStyle(
                                  fontSize: 12 * scaleFactor,
                                  color:
                                      isSendingOtp ? Colors.grey : _buttonColor,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            )
                            : null,
                  ),
                  if (showOtpField) ...[
                    SizedBox(height: 16 * scaleFactor),
                    CustomTextField(
                      label: "Enter OTP",
                      icon: Icons.lock_clock_outlined,
                      scaleFactor: scaleFactor,
                      controller: otpController,
                      keyboardType: TextInputType.number,
                      borderColor: otpError ? Colors.red : Colors.grey,
                      errorText: otpError ? "Please enter the OTP" : null,
                    ),
                  ],
                  SizedBox(height: 16 * scaleFactor),
                  CustomTextField(
                    label: "Password",
                    icon: Icons.lock_outline,
                    obscureText: obscurePassword,
                    scaleFactor: scaleFactor,
                    controller: passwordController,
                    keyboardType: TextInputType.visiblePassword,
                    borderColor: passwordError ? Colors.red : Colors.grey,
                    errorText: passwordError ? "Please enter a password" : null,
                    suffix: IconButton(
                      icon: Icon(
                        obscurePassword
                            ? Icons.visibility_off
                            : Icons.visibility,
                        size: 22 * scaleFactor,
                      ),
                      onPressed: () {
                        setState(() => obscurePassword = !obscurePassword);
                        print(
                          '🔹 Password visibility toggled: $obscurePassword',
                        );
                      },
                    ),
                  ),
                  SizedBox(height: 16 * scaleFactor),
                  CustomTextField(
                    label: "Confirm Password",
                    icon: Icons.lock_outline,
                    obscureText: obscureConfirmPassword,
                    scaleFactor: scaleFactor,
                    controller: confirmPasswordController,
                    keyboardType: TextInputType.visiblePassword,
                    borderColor:
                        confirmPasswordError ? Colors.red : Colors.grey,
                    errorText:
                        confirmPasswordError ? "Passwords do not match" : null,
                    suffix: IconButton(
                      icon: Icon(
                        obscureConfirmPassword
                            ? Icons.visibility_off
                            : Icons.visibility,
                        size: 22 * scaleFactor,
                      ),
                      onPressed: () {
                        setState(
                          () =>
                              obscureConfirmPassword = !obscureConfirmPassword,
                        );
                        print(
                          '🔹 Confirm password visibility toggled: $obscureConfirmPassword',
                        );
                      },
                    ),
                  ),
                  SizedBox(height: 30 * scaleFactor),
                  CustomButton(
                    label: isLoading ? "Processing..." : "Sign Up",
                    color: _buttonColor,
                    scaleFactor: scaleFactor,
                    onPressed: isLoading ? null : _onSignUpPressed,
                  ),
                  SizedBox(height: 25 * scaleFactor),
                  CustomDividerWithText(text: "OR", scaleFactor: scaleFactor),
                  SizedBox(height: 8 * scaleFactor),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Already have an account? ",
                        style: TextStyle(fontSize: 14 * scaleFactor),
                      ),
                      TextButton(
                        onPressed:
                            isLoading
                                ? null
                                : () {
                                  print('➡️ Navigating to Login screen');
                                  Navigator.pushReplacementNamed(
                                    context,
                                    AppRoutes.login,
                                  );
                                },
                        child: Text(
                          "Login",
                          style: TextStyle(
                            color: _buttonColor,
                            fontWeight: FontWeight.bold,
                            fontSize: 14 * scaleFactor,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
