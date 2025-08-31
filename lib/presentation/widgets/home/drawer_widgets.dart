import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class DrawerMenuItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final double scaleFactor;
  final int badgeCount;
  final bool isLogout;
  final VoidCallback? onTap;

  const DrawerMenuItem({
    super.key,
    required this.icon,
    required this.title,
    required this.scaleFactor,
    this.badgeCount = 0,
    this.isLogout = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final Color iconColor =
        isLogout
            ? const Color(0xFFFF6B6B)
            : (isDark ? Colors.white : const Color(0xFF6A5AE0));
    final Color textColor =
        isLogout
            ? const Color(0xFFFF6B6B)
            : (isDark ? Colors.white : Colors.black);
    final Color bgColor = isDark ? const Color(0xFF2A2A2A) : Colors.white;

    return Container(
      margin: EdgeInsets.only(bottom: 8 * scaleFactor),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow:
            isDark
                ? null
                : [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
      ),
      child: ListTile(
        leading: Container(
          width: 40 * scaleFactor,
          height: 40 * scaleFactor,
          decoration: BoxDecoration(
            color:
                isLogout
                    ? const Color(0xFFFF6B6B).withOpacity(0.1)
                    : iconColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, size: 20 * scaleFactor, color: iconColor),
        ),
        title: Text(
          title,
          style: GoogleFonts.poppins(
            fontSize: 14 * scaleFactor,
            fontWeight: FontWeight.w500,
            color: textColor,
          ),
        ),
        trailing:
            badgeCount > 0
                ? Container(
                  padding: EdgeInsets.all(6 * scaleFactor),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFF6B6B),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    badgeCount.toString(),
                    style: GoogleFonts.poppins(
                      fontSize: 10 * scaleFactor,
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                )
                : Icon(
                  Icons.arrow_forward_ios_rounded,
                  size: 16 * scaleFactor,
                  color: isDark ? Colors.grey[600] : Colors.grey[400],
                ),
        onTap: onTap,
        contentPadding: EdgeInsets.symmetric(
          horizontal: 12 * scaleFactor,
          vertical: 0,
        ),
        visualDensity: VisualDensity.compact,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}

class SocialIcon extends StatelessWidget {
  final IconData icon;
  final double scaleFactor;

  const SocialIcon(this.icon, this.scaleFactor, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 36 * scaleFactor,
      height: 36 * scaleFactor,
      decoration: BoxDecoration(
        color: Colors.grey.withOpacity(0.1),
        shape: BoxShape.circle,
      ),
      child: Icon(icon, size: 18 * scaleFactor, color: Colors.grey[600]),
    );
  }
}
