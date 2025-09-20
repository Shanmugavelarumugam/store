import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CategoryList extends StatelessWidget {
  final List<Map<String, String>> subCategories;
  final int selectedIndex;
  final Function(int) onTap;

  const CategoryList({
    super.key,
    required this.subCategories,
    required this.selectedIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF8F9FA),
        borderRadius: BorderRadius.circular(12),
      ),
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: 8),
        itemCount: subCategories.length,
        itemBuilder: (_, index) {
          final item = subCategories[index];
          final color = Color(int.parse(item['color']!));
          final isSelected = index == selectedIndex;

          return Container(
            margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.white, // always white
              borderRadius: BorderRadius.circular(10),
              border:
                  isSelected
                      ? Border.all(color: color, width: 2)
                      : null, // only border
              boxShadow: [
                BoxShadow(
                  color: color.withOpacity(0.1),
                  blurRadius: 6,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () => onTap(index),
                borderRadius: BorderRadius.circular(10),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 14,
                    horizontal: 12,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: color.withOpacity(
                            0.15,
                          ), // always light background
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          _getIconForCategory(item['name']!),
                          size: 28,
                          color: color, // always colored icon
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        item['name']!,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.poppins(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: const Color(0xFF1A1A1A), // always black text
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  IconData _getIconForCategory(String categoryName) {
    switch (categoryName) {
      case 'Mobiles & Accessories':
        return Icons.smartphone;
      case 'Laptops & Accessories':
        return Icons.laptop;
      case 'Computers & Components':
        return Icons.desktop_mac;
      case 'Audio & Wearables':
        return Icons.headphones;
      case 'Cameras & Photography':
        return Icons.camera_alt;
      case 'TVs & Home Entertainment':
        return Icons.tv;
      case 'Gaming':
        return Icons.sports_esports;
      case 'Home Appliances':
        return Icons.kitchen;
      case 'Networking & Smart Devices':
        return Icons.router;
      case 'Electronic Accessories':
        return Icons.devices_other;
      default:
        return Icons.category;
    }
  }
}
