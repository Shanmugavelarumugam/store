import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:store/data/repositories/wishlist_repository.dart';
import 'package:store/presentation/screens/Profile/profile_screen.dart';
import 'package:store/presentation/screens/wishlist/wishlist_screen.dart';
import 'package:iconsax/iconsax.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'drawer_widgets.dart';
import 'package:store/routes/app_routes.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:store/bloc/auth/auth_bloc.dart';
import 'package:store/bloc/auth/auth_event.dart';

class AppDrawer extends StatefulWidget {
  const AppDrawer({super.key});

  @override
  State<AppDrawer> createState() => _AppDrawerState();
}

class _AppDrawerState extends State<AppDrawer> {
  int wishlistCount = 0;
  List<int> wishlistIds = [];

  String userName = '';
  String userEmail = '';
  String? userPhone;

  @override
  void initState() {
    super.initState();
    _loadWishlist();
    _loadUser();
  }

  Future<void> _loadUser() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      userName = prefs.getString('user_name') ?? '';
      userEmail = prefs.getString('user_email') ?? '';
      userPhone = prefs.getString('user_phone');
    });
  }

  Future<void> _loadWishlist() async {
    final prefs = await SharedPreferences.getInstance();
    final userId = prefs.getInt("user_id");
    if (userId != null) {
      final repo = WishlistRepository();
      final wishlist = await repo.getWishlistByUserId(userId);
      setState(() {
        wishlistCount = wishlist.length;
        wishlistIds = wishlist.map((e) => e['productId'] as int).toList();
      });
    }
  }

  Future<void> _toggleWishlist(int productId) async {
    final prefs = await SharedPreferences.getInstance();
    final userId = prefs.getInt("user_id");
    if (userId == null) return;

    final repo = WishlistRepository();
    if (wishlistIds.contains(productId)) {
      await repo.removeFromWishlist(userId, productId);
    } else {
      await repo.addToWishlist(userId, productId);
    }

    await _loadWishlist();
  }

  Future<void> _logout() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder:
          (_) => AlertDialog(
            title: const Text('Logout'),
            content: const Text('Are you sure you want to logout?'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: const Text('Cancel'),
              ),
              TextButton(
                onPressed: () => Navigator.pop(context, true),
                child: const Text('Logout'),
              ),
            ],
          ),
    );

    if (confirm == true) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.clear(); // clear all saved data

      // Notify AuthBloc
      context.read<AuthBloc>().add(LogoutEvent());

      // Navigate to login screen and remove all previous routes
      Navigator.pushNamedAndRemoveUntil(
        context,
        AppRoutes.login,
        (route) => false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final scaleFactor = screenWidth / 350;
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Drawer(
      backgroundColor: isDark ? const Color(0xFF1A1A1A) : Colors.white,
      elevation: 0,
      child: Column(
        children: [
          // Drawer Header
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(20 * scaleFactor),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors:
                    isDark
                        ? [const Color(0xFF6A5AE0), const Color(0xFF9087E5)]
                        : [const Color(0xFF6A5AE0), const Color(0xFF8A80F2)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(20),
                bottomRight: Radius.circular(20),
              ),
            ),
            child: SafeArea(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 60 * scaleFactor,
                        height: 60 * scaleFactor,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: Colors.white.withOpacity(0.3),
                            width: 2,
                          ),
                          gradient: LinearGradient(
                            colors: [
                              Colors.white.withOpacity(0.2),
                              Colors.white.withOpacity(0.1),
                            ],
                          ),
                        ),
                        child: const Icon(Icons.person, color: Colors.white),
                      ),
                      const Spacer(),
                      IconButton(
                        icon: Icon(
                          Icons.settings_outlined,
                          size: 24 * scaleFactor,
                          color: Colors.white.withOpacity(0.8),
                        ),
                        onPressed: () {},
                      ),
                    ],
                  ),
                  SizedBox(height: 15 * scaleFactor),
                  Text(
                    'Welcome,',
                    style: GoogleFonts.poppins(
                      color: Colors.white.withOpacity(0.8),
                      fontSize: 14 * scaleFactor,
                    ),
                  ),
                  SizedBox(height: 4 * scaleFactor),
                  Text(
                    userName.isNotEmpty ? userName : 'Guest User',
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontSize: 18 * scaleFactor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 8 * scaleFactor),
                  Row(
                    children: [
                      Icon(
                        Icons.email_outlined,
                        size: 16 * scaleFactor,
                        color: Colors.white,
                      ),
                      SizedBox(width: 6 * scaleFactor),
                      Flexible(
                        child: Text(
                          userEmail.isNotEmpty
                              ? userEmail
                              : 'guest@example.com',
                          style: GoogleFonts.poppins(
                            color: Colors.white.withOpacity(0.9),
                            fontSize: 12 * scaleFactor,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 6 * scaleFactor),
                  if (userPhone != null)
                    Row(
                      children: [
                        Icon(
                          Icons.phone_outlined,
                          size: 16 * scaleFactor,
                          color: Colors.white,
                        ),
                        SizedBox(width: 6 * scaleFactor),
                        Text(
                          userPhone!,
                          style: GoogleFonts.poppins(
                            color: Colors.white.withOpacity(0.9),
                            fontSize: 12 * scaleFactor,
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            ),
          ),

          // Menu + footer
          Expanded(
            child: ListView(
              padding: EdgeInsets.all(16 * scaleFactor),
              children: [
                DrawerMenuItem(
                  icon: Iconsax.home,
                  title: 'Home',
                  scaleFactor: scaleFactor,
                  onTap: () {},
                ),
                DrawerMenuItem(
                  icon: Iconsax.profile_2user,
                  title: 'Profile',
                  scaleFactor: scaleFactor,
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ProfileScreen(scaleFactor: scaleFactor),
                      ),
                    );
                  },
                ),
                DrawerMenuItem(
                  icon: Iconsax.shopping_bag,
                  title: 'My Orders',
                  scaleFactor: scaleFactor,
                  onTap: () {},
                ),
                DrawerMenuItem(
                  icon: Iconsax.heart,
                  title: 'Wishlist',
                  scaleFactor: scaleFactor,
                  badgeCount: wishlistCount,
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const WishlistScreen()),
                    ).then((_) => _loadWishlist());
                  },
                ),
                DrawerMenuItem(
                  icon: Iconsax.notification,
                  title: 'Notifications',
                  scaleFactor: scaleFactor,
                  badgeCount: 5,
                ),
                DrawerMenuItem(
                  icon: Iconsax.setting_2,
                  title: 'Settings',
                  scaleFactor: scaleFactor,
                  onTap: () {},
                ),
                DrawerMenuItem(
                  icon: Iconsax.support,
                  title: 'Help & Support',
                  scaleFactor: scaleFactor,
                  onTap: () {},
                ),
                SizedBox(height: 20 * scaleFactor),
                Divider(
                  color: isDark ? Colors.grey[700] : Colors.grey[300],
                  thickness: 1,
                ),
                SizedBox(height: 10 * scaleFactor),
                DrawerMenuItem(
                  icon: Iconsax.logout,
                  title: 'Logout',
                  scaleFactor: scaleFactor,
                  isLogout: true,
                  onTap: () {
                    context.read<AuthBloc>().add(LogoutEvent());
                    Navigator.pushNamedAndRemoveUntil(
                      context,
                      AppRoutes.login,
                      (route) => false,
                    );
                  },
                ),

                SizedBox(height: 30 * scaleFactor),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    SocialIcon(FontAwesomeIcons.facebookF, scaleFactor),
                    SocialIcon(FontAwesomeIcons.twitter, scaleFactor),
                    SocialIcon(FontAwesomeIcons.youtube, scaleFactor),
                    SocialIcon(FontAwesomeIcons.instagram, scaleFactor),
                  ],
                ),
                SizedBox(height: 16 * scaleFactor),
                Center(
                  child: Text(
                    'App Version 1.0.0',
                    style: GoogleFonts.poppins(
                      fontSize: 12 * scaleFactor,
                      color: isDark ? Colors.grey[500] : Colors.grey[600],
                    ),
                  ),
                ),
                SizedBox(height: 4 * scaleFactor),
                Center(
                  child: Text(
                    '© 2025 ShopEasy. All rights reserved',
                    style: GoogleFonts.poppins(
                      fontSize: 10 * scaleFactor,
                      color: isDark ? Colors.grey[600] : Colors.grey[500],
                    ),
                  ),
                ),
                SizedBox(height: 30 * scaleFactor),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
