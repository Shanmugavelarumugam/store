import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:store/presentation/widgets/auth/custom_text_field.dart';
import 'package:store/presentation/widgets/auth/auth_title.dart';
import 'package:store/presentation/widgets/auth/custom_button.dart';
import 'package:store/routes/app_routes.dart';

class ForgotPasswordScreen extends StatelessWidget {
  ForgotPasswordScreen({super.key});

  static const _bgColor = Color(0xFFF2FEFE);
  static const _fieldFillColor = Colors.white;
  static const _buttonColor = Colors.blue;

  final emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final scaleFactor = size.width / 390;

    return Scaffold(
      backgroundColor: _bgColor,
      appBar: AppBar(
        backgroundColor: _bgColor,
        elevation: 0,
        leadingWidth: 60, // increase the width of the leading area
        leading: Padding(
          padding: const EdgeInsets.only(
            left: 20.0,
            top: 20,
          ), // "2 step" right shift
          child: IconButton(
            icon: Icon(
              Icons.arrow_back_ios,
              color: Colors.black,
              size: 28, // ← increase this value
            ),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ),
      ),

      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final horizontalPadding = constraints.maxWidth < 400 ? 16.0 : 24.0;
            final logoHeight = constraints.maxHeight * 0.25;

            return SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                horizontal: horizontalPadding,
                vertical: 20 * scaleFactor,
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 500),
                  child: Column(
                    children: [
                      // Logo
                      Image.network(
                        'https://marketplace.canva.com/EAGQ1aYlOWs/1/0/1600w/canva-blue-colorful-illustrative-e-commerce-online-shop-logo-bHiX_0QpJxE.jpg',
                        height: logoHeight,
                        fit: BoxFit.contain,
                      ),
                      SizedBox(height: 10 * scaleFactor),

                      // Forgot Password Form Card
                      Card(
                        elevation: 6,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        color: Colors.white,
                        child: Padding(
                          padding: EdgeInsets.all(20.0 * scaleFactor),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              AuthTitle(
                                title: "Forgot Password",
                                scaleFactor: scaleFactor,
                              ),
                              SizedBox(height: 10 * scaleFactor),
                              Text(
                                "Enter your email or phone number and we will send you a link to reset your password.",
                                style: GoogleFonts.poppins(
                                  fontSize: 14 * scaleFactor,
                                  color: Colors.grey[600],
                                ),
                              ),
                              SizedBox(height: 30 * scaleFactor),

                              // Email Field
                              CustomTextField(
                                label: "Email or Phone",
                                icon: Icons.email_outlined,
                                scaleFactor: scaleFactor,
                                fillColor: _fieldFillColor,
                                borderRadius: 14,
                                controller: emailController,
                                keyboardType: TextInputType.emailAddress,
                              ),
                              SizedBox(height: 20 * scaleFactor),

                              // Send Button
                              CustomButton(
                                label: "Send Reset Link",
                                onPressed: () {
                                  // Navigate to OTP verification screen and pass the email/phone
                                  Navigator.pushNamed(
                                    context,
                                    AppRoutes.otpVerification,
                                    arguments: emailController.text.trim(),
                                  );
                                },
                                color: _buttonColor,
                                scaleFactor: scaleFactor,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
