import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iconsax/iconsax.dart';

class LoadingState extends StatelessWidget {
  final String message;
  final double scaleFactor;

  const LoadingState({
    super.key,
    required this.message,
    this.scaleFactor = 1.0,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(24 * scaleFactor),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              width: 48 * scaleFactor,
              height: 48 * scaleFactor,
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(
                  const Color(0xFF6A5AE0),
                ),
                strokeWidth: 3 * scaleFactor,
              ),
            ),

            SizedBox(height: 16 * scaleFactor),

            Text(
              message,
              style: GoogleFonts.poppins(
                fontSize: 16 * scaleFactor,
                fontWeight: FontWeight.w500,
                color: const Color(0xFF64748B),
              ),
              textAlign: TextAlign.center,
            ),

            SizedBox(height: 8 * scaleFactor),

            Text(
              'Please wait...',
              style: GoogleFonts.poppins(
                fontSize: 12 * scaleFactor,
                color: const Color(0xFF94A3B8),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
