import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:store/presentation/widgets/auth/custom_button.dart';
import 'package:store/routes/app_routes.dart';

class OtpVerificationScreen extends StatefulWidget {
  final String emailOrPhone;

  const OtpVerificationScreen({super.key, required this.emailOrPhone});

  @override
  State<OtpVerificationScreen> createState() => _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends State<OtpVerificationScreen> {
  // Modern color palette
  static const Color primaryColor = Color(0xFF6A5AE0);
  static const Color accentColor = Color(0xFF8B78FF);
  static const Color backgroundColor = Color(0xFFF8FAFC);
  static const Color surfaceColor = Colors.white;
  static const Color textPrimary = Color(0xFF1E293B);
  static const Color textSecondary = Color(0xFF64748B);
  static const Color borderColor = Color(0xFFE2E8F0);
  static const Color successColor = Color(0xFF5EC9A9);

  final List<TextEditingController> _otpControllers = List.generate(
    6,
    (index) => TextEditingController(),
  );
  final List<FocusNode> _otpFocusNodes = List.generate(
    6,
    (index) => FocusNode(),
  );
  int _resendCooldown = 30;
  bool _isResendEnabled = false;
  Timer? _resendTimer;

  @override
  void initState() {
    super.initState();
    _startResendTimer();

    // Setup OTP field navigation
    for (int i = 0; i < _otpControllers.length; i++) {
      _otpControllers[i].addListener(() {
        if (_otpControllers[i].text.length == 1 &&
            i < _otpControllers.length - 1) {
          FocusScope.of(context).requestFocus(_otpFocusNodes[i + 1]);
        }
      });
    }
  }

  @override
  void dispose() {
    for (var controller in _otpControllers) {
      controller.dispose();
    }
    for (var focusNode in _otpFocusNodes) {
      focusNode.dispose();
    }
    _resendTimer?.cancel();
    super.dispose();
  }

  void _startResendTimer() {
    _isResendEnabled = false;
    _resendCooldown = 30;
    _resendTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_resendCooldown <= 0) {
        timer.cancel();
        setState(() => _isResendEnabled = true);
      } else {
        setState(() => _resendCooldown--);
      }
    });
  }

  void _resendOtp() {
    // TODO: Implement resend OTP logic
    _startResendTimer();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text("OTP sent successfully"),
        backgroundColor: successColor,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  String get _enteredOtp => _otpControllers.map((c) => c.text).join();

  void _verifyOtp() {
    if (_enteredOtp.length == 6) {
      // TODO: Implement OTP verification logic
      Navigator.pushReplacementNamed(context, AppRoutes.home);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please enter the complete OTP"),
          backgroundColor: Colors.orange,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final scaleFactor = size.width / 390;
    final isSmallScreen = size.width < 350;

    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: isSmallScreen ? 20 : 32,
            vertical: 16,
          ),
          child: Column(
            children: [
              // Header with back button
              _buildHeader(context, scaleFactor),
              SizedBox(height: 24 * scaleFactor),

              // Main content
              _buildContent(context, scaleFactor, isSmallScreen),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, double scaleFactor) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 8 * scaleFactor),
      child: Row(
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
            "Back",
            style: GoogleFonts.poppins(
              fontSize: 16 * scaleFactor,
              color: textPrimary,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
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
          // Illustration
          _buildIllustration(scaleFactor, isSmallScreen),
          SizedBox(height: 32 * scaleFactor),

          // Title and description
          _buildTitleSection(scaleFactor),
          SizedBox(height: 32 * scaleFactor),

          // OTP input fields
          _buildOtpInputFields(context, scaleFactor, isSmallScreen),
          SizedBox(height: 32 * scaleFactor),

          // Verify button
          _buildVerifyButton(scaleFactor),
          SizedBox(height: 24 * scaleFactor),

          // Resend OTP section
          _buildResendSection(scaleFactor),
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
            Icons.verified_user_rounded,
            size: isSmallScreen ? 60 : 70,
            color: primaryColor,
          ),
        ),
        SizedBox(height: 16 * scaleFactor),
        Text(
          "Verification Code",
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
          "Enter Verification Code",
          style: GoogleFonts.poppins(
            fontSize: 14 * scaleFactor,
            fontWeight: FontWeight.w700,
            color: textPrimary,
          ),
        ),
        SizedBox(height: 8 * scaleFactor),
        RichText(
          text: TextSpan(
            style: GoogleFonts.poppins(
              fontSize: 14 * scaleFactor,
              color: textSecondary,
              height: 1.5,
            ),
            children: [
              const TextSpan(
                text: "We've sent a 6-digit verification code to ",
              ),
              TextSpan(
                text: widget.emailOrPhone,
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w600,
                  color: textPrimary,
                ),
              ),
              const TextSpan(text: ". Enter the code below to continue."),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildOtpInputFields(
    BuildContext context,
    double scaleFactor,
    bool isSmallScreen,
  ) {
    final screenWidth = MediaQuery.of(context).size.width;
    final availableWidth =
        screenWidth - (isSmallScreen ? 40 : 64) - 32; // Subtract padding
    final otpFieldSize =
        (availableWidth - (5 * 8)) / 6; // 5 gaps between 6 fields

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Verification Code",
          style: GoogleFonts.poppins(
            fontSize: 14 * scaleFactor,
            fontWeight: FontWeight.w600,
            color: textPrimary,
          ),
        ),
        SizedBox(height: 12 * scaleFactor),
        SizedBox(
          width: double.infinity,
          child: Wrap(
            alignment: WrapAlignment.spaceBetween,
            spacing: 8, // Horizontal spacing between fields
            runSpacing: 8, // Vertical spacing if needed
            children: List.generate(6, (index) {
              return SizedBox(
                width: otpFieldSize,
                height: otpFieldSize,
                child: TextField(
                  controller: _otpControllers[index],
                  focusNode: _otpFocusNodes[index],
                  keyboardType: TextInputType.number,
                  textAlign: TextAlign.center,
                  maxLength: 1,
                  style: GoogleFonts.poppins(
                    fontSize: 18 * scaleFactor,
                    fontWeight: FontWeight.w600,
                    color: textPrimary,
                  ),
                  decoration: InputDecoration(
                    counterText: "",
                    filled: true,
                    fillColor: const Color(0xFFF8FAFC),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                        color: borderColor,
                        width: 1.5,
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                        color: borderColor,
                        width: 1.5,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                        color: primaryColor,
                        width: 2.0,
                      ),
                    ),
                    contentPadding: EdgeInsets.zero,
                  ),
                  onChanged: (value) {
                    if (value.isNotEmpty && index < 5) {
                      FocusScope.of(
                        context,
                      ).requestFocus(_otpFocusNodes[index + 1]);
                    } else if (value.isEmpty && index > 0) {
                      FocusScope.of(
                        context,
                      ).requestFocus(_otpFocusNodes[index - 1]);
                    }
                  },
                ),
              );
            }),
          ),
        ),
      ],
    );
  }

  Widget _buildVerifyButton(double scaleFactor) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: _verifyOtp,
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
        child: Text(
          "Verify Code",
          style: GoogleFonts.poppins(
            fontSize: 16 * scaleFactor,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Widget _buildResendSection(double scaleFactor) {
    return Column(
      children: [
        Divider(color: borderColor, thickness: 1, height: 1),
        SizedBox(height: 16 * scaleFactor),
        Wrap(
          alignment: WrapAlignment.center,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(
              "Didn't receive the code? ",
              style: GoogleFonts.poppins(
                fontSize: 14 * scaleFactor,
                color: textSecondary,
              ),
            ),
            if (!_isResendEnabled)
              Text(
                "Resend in $_resendCooldown s",
                style: GoogleFonts.poppins(
                  fontSize: 14 * scaleFactor,
                  color: textSecondary,
                  fontWeight: FontWeight.w600,
                ),
              )
            else
              TextButton(
                onPressed: _resendOtp,
                style: TextButton.styleFrom(
                  padding: EdgeInsets.zero,
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: Text(
                  "Resend OTP",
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
