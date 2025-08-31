import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class BottomNavBar extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onTap;

  const BottomNavBar({
    super.key,
    required this.selectedIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final scaleFactor = screenWidth / 390; // Base width = 390

    return SizedBox(
      height: 80 * scaleFactor,
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.topCenter,
        children: [
          // Background with curved edges
          Container(
            margin: EdgeInsets.symmetric(
              horizontal: 16 * scaleFactor,
              vertical: 8 * scaleFactor,
            ),
            height: 64 * scaleFactor,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(30 * scaleFactor),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF6A5AE0).withOpacity(0.15),
                  blurRadius: 20 * scaleFactor,
                  offset: Offset(0, 8 * scaleFactor),
                ),
              ],
            ),
          ),

          // Navigation items
          Container(
            margin: EdgeInsets.symmetric(
              horizontal: 20 * scaleFactor,
              vertical: 5 * scaleFactor,
            ),
            height: 60 * scaleFactor,
            decoration: BoxDecoration(
              color: Colors.transparent,
              borderRadius: BorderRadius.circular(35 * scaleFactor),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _navItem(
                  Icons.home_outlined,
                  Icons.home,
                  'Home',
                  0,
                  scaleFactor,
                ),
                _navItem(
                  Icons.category_outlined,
                  Icons.category,
                  'Category',
                  1,
                  scaleFactor,
                ),
                _navItem(
                  Icons.account_balance_wallet_outlined,
                  Icons.account_balance_wallet,
                  'Wallet',
                  2,
                  scaleFactor,
                ),
                _navItem(
                  Icons.shopping_cart_outlined,
                  Icons.shopping_cart,
                  'Cart',
                  3,
                  scaleFactor,
                ),
                _navItem(
                  Icons.list_alt_outlined,
                  Icons.list_alt,
                  'Orders',
                  4,
                  scaleFactor,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _navItem(
    IconData outlineIcon,
    IconData filledIcon,
    String label,
    int index,
    double scaleFactor,
  ) {
    final isSelected = selectedIndex == index;
    final color =
        isSelected ? const Color(0xFF6A5AE0) : const Color(0xFF9E9E9E);

    return GestureDetector(
      onTap: () => onTap(index),
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: 70 * scaleFactor,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (isSelected)
              // Selected item with bubble effect
              Stack(
                clipBehavior: Clip.none,
                alignment: Alignment.center,
                children: [
                  // Background bubble
                  Container(
                    width: 50 * scaleFactor,
                    height: 50 * scaleFactor,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [Color(0xFF6A5AE0), Color(0xFF9087E5)],
                      ),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF6A5AE0).withOpacity(0.4),
                          blurRadius: 8 * scaleFactor,
                          offset: Offset(0, 4 * scaleFactor),
                        ),
                      ],
                    ),
                    child: Icon(
                      filledIcon,
                      color: Colors.white,
                      size: 24 * scaleFactor,
                    ),
                  ),
                  // Pulse animation (optional)
                  // You can add an animation controller for a pulsing effect
                ],
              )
            else
              // Unselected item
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(outlineIcon, color: color, size: 24 * scaleFactor),
                  SizedBox(height: 4 * scaleFactor),
                  Text(
                    label,
                    style: GoogleFonts.poppins(
                      color: color,
                      fontSize: 10 * scaleFactor,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
