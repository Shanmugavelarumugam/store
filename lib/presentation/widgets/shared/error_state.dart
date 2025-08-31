import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iconsax/iconsax.dart';

class ErrorState extends StatelessWidget {
  final String message;
  final String? subtitle;
  final VoidCallback? onRetry;
  final double scaleFactor;

  const ErrorState({
    super.key,
    required this.message,
    this.subtitle,
    this.onRetry,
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
            Icon(
              Iconsax.close_circle,
              size: 64 * scaleFactor,
              color: const Color(0xFFFF4757),
            ),

            SizedBox(height: 16 * scaleFactor),

            Text(
              message,
              style: GoogleFonts.poppins(
                fontSize: 18 * scaleFactor,
                fontWeight: FontWeight.w600,
                color: const Color(0xFF1E293B),
              ),
              textAlign: TextAlign.center,
            ),

            if (subtitle != null) ...[
              SizedBox(height: 8 * scaleFactor),
              Text(
                subtitle!,
                style: GoogleFonts.poppins(
                  fontSize: 14 * scaleFactor,
                  color: const Color(0xFF64748B),
                ),
                textAlign: TextAlign.center,
              ),
            ],

            if (onRetry != null) ...[
              SizedBox(height: 24 * scaleFactor),
              ElevatedButton.icon(
                onPressed: onRetry,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF6A5AE0),
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(
                    horizontal: 20 * scaleFactor,
                    vertical: 12 * scaleFactor,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                icon: Icon(Iconsax.refresh, size: 18 * scaleFactor),
                label: Text(
                  'Try Again',
                  style: GoogleFonts.poppins(
                    fontSize: 14 * scaleFactor,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
