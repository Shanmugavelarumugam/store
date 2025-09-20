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
  // Modern color palette
  static const Color primaryColor = Color(0xFF6A5AE0);
  static const Color accentColor = Color(0xFF8B78FF);
  static const Color backgroundColor = Color(0xFFF8FAFC);
  static const Color surfaceColor = Colors.white;
  static const Color textPrimary = Color(0xFF1E293B);
  static const Color textSecondary = Color(0xFF64748B);
  static const Color errorColor = Color(0xFFFF4757);
  static const Color successColor = Color(0xFF5EC9A9);
  static const Color borderColor = Color(0xFFE2E8F0);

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

    if (nameError ||
        phoneError ||
        emailError ||
        passwordError ||
        confirmPasswordError ||
        otpError ||
        emailNotVerified) {
      return;
    }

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
    final isSmallScreen = size.width < 350;

    return Scaffold(
      backgroundColor: backgroundColor,
      body: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is OtpRequestedSuccess) {
            setState(() {
              showOtpField = true;
              isSendingOtp = false;
              emailNotVerified = false;
              otpError = false;
            });
            startOtpCooldown();
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: const Text("OTP sent. Check your email."),
                backgroundColor: successColor,
                behavior: SnackBarBehavior.floating,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            );
          }

          if (state is RegisterSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: const Text("Registration successful"),
                backgroundColor: successColor,
                behavior: SnackBarBehavior.floating,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            );
            Navigator.pushReplacementNamed(context, AppRoutes.login);
          }

          if (state is AuthError) {
            setState(() => isSendingOtp = false);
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
        builder: (context, state) {
          final isLoading = state is AuthLoading;

          return SafeArea(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                horizontal: isSmallScreen ? 20 : 32,
                vertical: 16,
              ),
              child: Column(
                children: [
                  // Header section
                  _buildHeader(scaleFactor, isSmallScreen),
                  SizedBox(height: 24 * scaleFactor),

                  // Sign up form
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
                          "Create Account",
                          style: TextStyle(
                            fontSize: (isSmallScreen ? 24 : 28) * scaleFactor,
                            fontWeight: FontWeight.w700,
                            color: textPrimary,
                          ),
                        ),
                        SizedBox(height: 8 * scaleFactor),
                        Text(
                          "Join us and start your journey",
                          style: TextStyle(
                            fontSize: 14 * scaleFactor,
                            color: textSecondary,
                          ),
                        ),
                        SizedBox(height: 32 * scaleFactor),

                        // Name field
                        _buildNameField(scaleFactor, isSmallScreen),
                        SizedBox(height: 20 * scaleFactor),

                        // Phone field
                        _buildPhoneField(scaleFactor, isSmallScreen),
                        SizedBox(height: 20 * scaleFactor),

                        // Email field with verification
                        _buildEmailField(scaleFactor, isSmallScreen, isLoading),

                        // OTP field (conditionally shown)
                        if (showOtpField) ...[
                          SizedBox(height: 20 * scaleFactor),
                          _buildOtpField(scaleFactor, isSmallScreen),
                        ],

                        SizedBox(height: 20 * scaleFactor),

                        // Password field
                        _buildPasswordField(scaleFactor, isSmallScreen),
                        SizedBox(height: 20 * scaleFactor),

                        // Confirm password field
                        _buildConfirmPasswordField(scaleFactor, isSmallScreen),
                        SizedBox(height: 24 * scaleFactor),

                        // Sign up button
                        _buildSignUpButton(scaleFactor, isLoading),
                        SizedBox(height: 32 * scaleFactor),

                        // Divider
                        _buildDivider(scaleFactor),
                        SizedBox(height: 24 * scaleFactor),

                        // Login prompt
                        _buildLoginPrompt(scaleFactor, isLoading),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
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
          "BookStore",
          style: TextStyle(
            fontSize: (isSmallScreen ? 28 : 32) * scaleFactor,
            fontWeight: FontWeight.w800,
            color: textPrimary,
            letterSpacing: -0.5,
          ),
        ),
        SizedBox(height: 4 * scaleFactor),
        Text(
          "Create your account",
          style: TextStyle(fontSize: 14 * scaleFactor, color: textSecondary),
        ),
      ],
    );
  }

  Widget _buildNameField(double scaleFactor, bool isSmallScreen) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Full Name",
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
              color: nameError ? errorColor : borderColor,
              width: 1.5,
            ),
          ),
          child: TextField(
            controller: nameController,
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
              hintText: "Enter your full name",
              hintStyle: TextStyle(
                fontSize: 14 * scaleFactor,
                color: textSecondary,
              ),
              border: InputBorder.none,
              prefixIcon: Icon(
                Icons.person_outlined,
                color: textSecondary,
                size: 22 * scaleFactor,
              ),
            ),
            onChanged: (value) {
              if (nameError) {
                setState(() {
                  nameError = false;
                });
              }
            },
          ),
        ),
        if (nameError)
          Padding(
            padding: EdgeInsets.only(top: 8 * scaleFactor),
            child: Text(
              "Please enter your name",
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

  Widget _buildPhoneField(double scaleFactor, bool isSmallScreen) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Phone Number",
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
              color: phoneError ? errorColor : borderColor,
              width: 1.5,
            ),
          ),
          child: TextField(
            controller: phoneController,
            keyboardType: TextInputType.phone,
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
              hintText: "Enter your phone number",
              hintStyle: TextStyle(
                fontSize: 14 * scaleFactor,
                color: textSecondary,
              ),
              border: InputBorder.none,
              prefixIcon: Icon(
                Icons.phone_outlined,
                color: textSecondary,
                size: 22 * scaleFactor,
              ),
            ),
            onChanged: (value) {
              if (phoneError) {
                setState(() {
                  phoneError = false;
                });
              }
            },
          ),
        ),
        if (phoneError)
          Padding(
            padding: EdgeInsets.only(top: 8 * scaleFactor),
            child: Text(
              "Please enter your phone number",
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

  Widget _buildEmailField(
    double scaleFactor,
    bool isSmallScreen,
    bool isLoading,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Email",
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
              color: emailError || emailNotVerified ? errorColor : borderColor,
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
              hintText: "Enter your email",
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
              suffixIcon:
                  showVerifyButton
                      ? Padding(
                        padding: EdgeInsets.only(right: 8 * scaleFactor),
                        child: SizedBox(
                          width: 80 * scaleFactor,
                          child: ElevatedButton(
                            onPressed:
                                isSendingOtp || otpCooldown > 0 || isLoading
                                    ? null
                                    : () {
                                      setState(() => isSendingOtp = true);
                                      context.read<AuthBloc>().add(
                                        RequestOtpEvent(
                                          email: emailController.text.trim(),
                                        ),
                                      );
                                    },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: primaryColor,
                              foregroundColor: Colors.white,
                              padding: EdgeInsets.symmetric(
                                horizontal: 8 * scaleFactor,
                                vertical: 8 * scaleFactor,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              elevation: 0,
                            ),
                            child: Text(
                              isSendingOtp
                                  ? "Sending..."
                                  : otpCooldown > 0
                                  ? "$otpCooldown s"
                                  : "Verify",
                              style: TextStyle(
                                fontSize: 12 * scaleFactor,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      )
                      : null,
            ),
            onChanged: (value) {
              if (emailError || emailNotVerified) {
                setState(() {
                  emailError = false;
                  emailNotVerified = false;
                });
              }
            },
          ),
        ),
        if (emailError)
          Padding(
            padding: EdgeInsets.only(top: 8 * scaleFactor),
            child: Text(
              "Please enter your email",
              style: TextStyle(
                fontSize: 12 * scaleFactor,
                color: errorColor,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        if (emailNotVerified)
          Padding(
            padding: EdgeInsets.only(top: 8 * scaleFactor),
            child: Text(
              "Please verify your email",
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

  Widget _buildOtpField(double scaleFactor, bool isSmallScreen) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Verification Code",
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
              color: otpError ? errorColor : borderColor,
              width: 1.5,
            ),
          ),
          child: TextField(
            controller: otpController,
            keyboardType: TextInputType.number,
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
              hintText: "Enter the OTP sent to your email",
              hintStyle: TextStyle(
                fontSize: 14 * scaleFactor,
                color: textSecondary,
              ),
              border: InputBorder.none,
              prefixIcon: Icon(
                Icons.lock_clock_outlined,
                color: textSecondary,
                size: 22 * scaleFactor,
              ),
            ),
            onChanged: (value) {
              if (otpError) {
                setState(() {
                  otpError = false;
                });
              }
            },
          ),
        ),
        if (otpError)
          Padding(
            padding: EdgeInsets.only(top: 8 * scaleFactor),
            child: Text(
              "Please enter the OTP",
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
              color: passwordError ? errorColor : borderColor,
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
              hintText: "Create a password",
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
                  setState(() => obscurePassword = !obscurePassword);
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
              "Please enter a password",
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

  Widget _buildConfirmPasswordField(double scaleFactor, bool isSmallScreen) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Confirm Password",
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
              color: confirmPasswordError ? errorColor : borderColor,
              width: 1.5,
            ),
          ),
          child: TextField(
            controller: confirmPasswordController,
            obscureText: obscureConfirmPassword,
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
              hintText: "Confirm your password",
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
                  obscureConfirmPassword
                      ? Icons.visibility_off
                      : Icons.visibility,
                  color: textSecondary,
                  size: 20 * scaleFactor,
                ),
                onPressed: () {
                  setState(
                    () => obscureConfirmPassword = !obscureConfirmPassword,
                  );
                },
              ),
            ),
            onChanged: (value) {
              if (confirmPasswordError) {
                setState(() {
                  confirmPasswordError = false;
                });
              }
            },
          ),
        ),
        if (confirmPasswordError)
          Padding(
            padding: EdgeInsets.only(top: 8 * scaleFactor),
            child: Text(
              "Passwords do not match",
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

  Widget _buildSignUpButton(double scaleFactor, bool isLoading) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: isLoading ? null : _onSignUpPressed,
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
            isLoading
                ? SizedBox(
                  width: 20 * scaleFactor,
                  height: 20 * scaleFactor,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation(Colors.white),
                  ),
                )
                : Text(
                  "Create Account",
                  style: TextStyle(
                    fontSize: 16 * scaleFactor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
      ),
    );
  }

  Widget _buildDivider(double scaleFactor) {
    return Row(
      children: [
        Expanded(child: Divider(color: borderColor, thickness: 1, height: 1)),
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
        Expanded(child: Divider(color: borderColor, thickness: 1, height: 1)),
      ],
    );
  }

  Widget _buildLoginPrompt(double scaleFactor, bool isLoading) {
    return Center(
      child: RichText(
        text: TextSpan(
          style: TextStyle(fontSize: 14 * scaleFactor, color: textSecondary),
          children: [
            TextSpan(text: "Already have an account? "),
            WidgetSpan(
              child: GestureDetector(
                onTap:
                    isLoading
                        ? null
                        : () {
                          Navigator.pushReplacementNamed(
                            context,
                            AppRoutes.login,
                          );
                        },
                child: Text(
                  "Login",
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
}
