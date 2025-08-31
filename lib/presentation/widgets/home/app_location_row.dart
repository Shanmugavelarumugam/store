import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppLocationRow extends StatelessWidget {
  final double scaleFactor;
  final VoidCallback? onLocationTap;

  const AppLocationRow({
    super.key,
    required this.scaleFactor,
    this.onLocationTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onLocationTap,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: 12 * scaleFactor,
          vertical: 8 * scaleFactor,
        ),
        decoration: BoxDecoration(
          color: const Color(0xFF6A5AE0).withOpacity(0.05),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Container(
              width: 32 * scaleFactor,
              height: 32 * scaleFactor,
              decoration: BoxDecoration(
                color: const Color(0xFF6A5AE0).withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.location_on_rounded,
                size: 18 * scaleFactor,
                color: const Color(0xFF6A5AE0),
              ),
            ),
            SizedBox(width: 8 * scaleFactor),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Delivery to',
                    style: GoogleFonts.poppins(
                      fontSize: 10 * scaleFactor,
                      color: const Color(0xFF666666),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    '123 Main Street, City',
                    style: GoogleFonts.poppins(
                      fontSize: 12 * scaleFactor,
                      color: const Color(0xFF1A1A1A),
                      fontWeight: FontWeight.w600,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios_rounded,
              size: 16 * scaleFactor,
              color: const Color(0xFF888888),
            ),
          ],
        ),
      ),
    );
  }
}
