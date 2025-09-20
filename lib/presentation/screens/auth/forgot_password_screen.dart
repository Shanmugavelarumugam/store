import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:store/bloc/auth/auth_bloc.dart';
import 'package:store/bloc/auth/auth_event.dart';
import 'package:store/bloc/auth/auth_state.dart';
import 'package:store/routes/app_routes.dart';

class ForgotPasswordScreen extends StatelessWidget {
  ForgotPasswordScreen({super.key});

  static const Color primaryColor = Color(0xFF6A5AE0);
  static const Color accentColor = Color(0xFF8B78FF);
  static const Color backgroundColor = Color(0xFFF8FAFC);
  static const Color surfaceColor = Colors.white;
  static const Color textPrimary = Color(0xFF1E293B);
  static const Color textSecondary = Color(0xFF64748B);
  static const Color borderColor = Color(0xFFE2E8F0);

  final emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final scaleFactor = size.width / 390;
    final isSmallScreen = size.width < 350;

    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: BlocListener<AuthBloc, AuthState>(
          listener: (context, state) {
            if (state is OtpRequestedSuccess) {
              Navigator.pushNamed(
                context,
                AppRoutes.otpVerification,
                arguments: emailController.text.trim(),
              );
            } else if (state is AuthError) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(state.message)));
            }
          },
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: isSmallScreen ? 20 : 32,
              vertical: 16,
            ),
            child: Column(
              children: [
                _buildHeader(context, scaleFactor),
                SizedBox(height: 24 * scaleFactor),
                _buildContent(context, scaleFactor, isSmallScreen),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, double scaleFactor) {
    return Row(
      children: [
        IconButton(
          icon: Icon(
            Icons.arrow_back_ios_rounded,
            size: 24 * scaleFactor,
            color: textPrimary,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        SizedBox(width: 8 * scaleFactor),
        Text(
          "Back to Login",
          style: GoogleFonts.poppins(
            fontSize: 16 * scaleFactor,
            color: textPrimary,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildContent(
    BuildContext context,
    double scaleFactor,
    bool isSmallScreen,
  ) {
    return Container(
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
          _buildIllustration(scaleFactor, isSmallScreen),
          SizedBox(height: 32 * scaleFactor),
          _buildTitleSection(scaleFactor),
          SizedBox(height: 24 * scaleFactor),
          _buildEmailField(scaleFactor, isSmallScreen),
          SizedBox(height: 32 * scaleFactor),
          _buildSendButton(context, scaleFactor),
          SizedBox(height: 24 * scaleFactor),
          _buildHelpSection(scaleFactor),
        ],
      ),
    );
  }

  Widget _buildIllustration(double scaleFactor, bool isSmallScreen) {
    return Column(
      children: [
        Container(
          width: isSmallScreen ? 120 : 140,
          height: isSmallScreen ? 120 : 140,
          decoration: BoxDecoration(
            color: primaryColor.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(
            Icons.lock_reset_rounded,
            size: isSmallScreen ? 60 : 70,
            color: primaryColor,
          ),
        ),
        SizedBox(height: 16 * scaleFactor),
        Text(
          "Password Recovery",
          style: GoogleFonts.poppins(
            fontSize: (isSmallScreen ? 20 : 24) * scaleFactor,
            fontWeight: FontWeight.w700,
            color: textPrimary,
          ),
        ),
      ],
    );
  }

  Widget _buildTitleSection(double scaleFactor) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Forgot your password?",
          style: GoogleFonts.poppins(
            fontSize: 14 * scaleFactor,
            fontWeight: FontWeight.w700,
            color: textPrimary,
          ),
        ),
        SizedBox(height: 8 * scaleFactor),
        Text(
          "Don't worry! Enter your email or phone number below and we'll send you a link to reset your password.",
          style: GoogleFonts.poppins(
            fontSize: 14 * scaleFactor,
            color: textSecondary,
            height: 1.5,
          ),
        ),
      ],
    );
  }

  Widget _buildEmailField(double scaleFactor, bool isSmallScreen) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Email or Phone Number",
          style: GoogleFonts.poppins(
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
            border: Border.all(color: borderColor, width: 1.5),
          ),
          child: TextField(
            controller: emailController,
            keyboardType: TextInputType.emailAddress,
            style: GoogleFonts.poppins(
              fontSize: 16 * scaleFactor,
              color: textPrimary,
              fontWeight: FontWeight.w500,
            ),
            decoration: InputDecoration(
              contentPadding: EdgeInsets.symmetric(
                horizontal: 16,
                vertical: isSmallScreen ? 14 : 16,
              ),
              hintText: "Enter your email or phone number",
              hintStyle: GoogleFonts.poppins(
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
          ),
        ),
      ],
    );
  }

  Widget _buildSendButton(BuildContext context, double scaleFactor) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        final isLoading = state is AuthLoading;

        return SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed:
                isLoading
                    ? null
                    : () {
                      final email = emailController.text.trim();
                      if (email.isNotEmpty) {
                        context.read<AuthBloc>().add(
                          RequestOtpEvent(email: email),
                        );
                      }
                    },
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
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 2,
                      ),
                    )
                    : Text(
                      "Send Reset Link",
                      style: GoogleFonts.poppins(
                        fontSize: 16 * scaleFactor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
          ),
        );
      },
    );
  }

  Widget _buildHelpSection(double scaleFactor) {
    return Column(
      children: [
        Divider(color: borderColor, thickness: 1, height: 1),
        SizedBox(height: 16 * scaleFactor),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.support_agent_rounded,
              size: 18 * scaleFactor,
              color: textSecondary,
            ),
            SizedBox(width: 8 * scaleFactor),
            Text(
              "Need help? ",
              style: GoogleFonts.poppins(
                fontSize: 14 * scaleFactor,
                color: textSecondary,
              ),
            ),
            GestureDetector(
              onTap: () {
                // Handle contact support
              },
              child: Text(
                "Contact Support",
                style: GoogleFonts.poppins(
                  fontSize: 14 * scaleFactor,
                  color: primaryColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
