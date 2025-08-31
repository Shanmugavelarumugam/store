// lib/presentation/widgets/custom_divider_with_text.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomDividerWithText extends StatelessWidget {
  final String text;
  final double scaleFactor;

  const CustomDividerWithText({
    super.key,
    required this.text,
    required this.scaleFactor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Divider(thickness: 1, color: Colors.grey[300])),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 8.0 * scaleFactor),
          child: Text(
            text,
            style: GoogleFonts.poppins(fontSize: 14 * scaleFactor),
          ),
        ),
        Expanded(child: Divider(thickness: 1, color: Colors.grey[300])),
      ],
    );
  }
}
