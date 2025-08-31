// lib/presentation/widgets/auth_title.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AuthTitle extends StatelessWidget {
  final String title;
  final double scaleFactor;

  const AuthTitle({super.key, required this.title, required this.scaleFactor});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        title,
        style: GoogleFonts.poppins(
          fontSize: 26 * scaleFactor,
          fontWeight: FontWeight.bold,
          color: Colors.blueGrey[900],
        ),
      ),
    );
  }
}
