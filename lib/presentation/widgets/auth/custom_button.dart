// lib/presentation/widgets/auth/custom_button.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final Color color;
  final double scaleFactor;

  const CustomButton({
    super.key,
    required this.label,
    required this.onPressed,
    required this.color,
    required this.scaleFactor,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 50 * scaleFactor,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12 * scaleFactor),
          ),
          padding: EdgeInsets.symmetric(vertical: 12 * scaleFactor),
        ),
        child: Text(
          label,
          style: GoogleFonts.inter(
            fontSize: 16 * scaleFactor,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
