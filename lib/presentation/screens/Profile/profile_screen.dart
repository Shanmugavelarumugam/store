import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iconsax/iconsax.dart';

class ProfileScreen extends StatelessWidget {
  final double scaleFactor;
  const ProfileScreen({super.key, required this.scaleFactor});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final isSmallScreen = screenWidth < 360;
    final isLargeScreen = screenWidth > 400;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          // App Bar with Profile Header
          SliverAppBar(
            expandedHeight: screenHeight * 0.28, // Responsive height
            floating: false,
            pinned: true,
            backgroundColor: const Color(0xFF6A5AE0),
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFF6A5AE0), Color(0xFF9087E5)],
                  ),
                ),
                child: SafeArea(
                  child: Padding(
                    padding: EdgeInsets.only(
                      top: MediaQuery.of(context).padding.top + 5,
                      left: 24 * scaleFactor,
                      right: 24 * scaleFactor,
                      bottom: 20 * scaleFactor,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        // Profile Avatar with Status Badge
                        Stack(
                          alignment: Alignment.bottomRight,
                          children: [
                            Container(
                              width: screenWidth * 0.22, // Responsive size
                              height: screenWidth * 0.22,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: Colors.white.withOpacity(0.3),
                                  width: 3,
                                ),
                                color: Colors.white,
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.2),
                                    blurRadius: 12,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: ClipOval(
                                child: Icon(
                                  Iconsax.profile_circle,
                                  size: screenWidth * 0.12,
                                  color: const Color(0xFF6A5AE0),
                                ),
                              ),
                            ),
                            // Online Status Badge
                            Container(
                              width: screenWidth * 0.06,
                              height: screenWidth * 0.06,
                              decoration: BoxDecoration(
                                color: Colors.green,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: Colors.white,
                                  width: 2,
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 10 * scaleFactor),
                        Text(
                          'John Doe',
                          style: GoogleFonts.poppins(
                            fontSize: isSmallScreen ? 20 : 22 * scaleFactor,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        SizedBox(height: 4 * scaleFactor),
                        Text(
                          'johndoe@example.com',
                          style: GoogleFonts.poppins(
                            fontSize: isSmallScreen ? 12 : 14 * scaleFactor,
                            color: Colors.white.withOpacity(0.9),
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        SizedBox(height: 12 * scaleFactor),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),

          // Main Content
          SliverList(
            delegate: SliverChildListDelegate([
              Padding(
                padding: EdgeInsets.all(isSmallScreen ? 16 : 20 * scaleFactor),
                child: Column(
                  children: [
                    // Quick Stats Cards
                    _buildStatsSection(isSmallScreen, isLargeScreen),

                    SizedBox(height: isSmallScreen ? 20 : 24 * scaleFactor),

                    // Personal Information
                    _buildInfoSection(isSmallScreen),

                    SizedBox(height: isSmallScreen ? 20 : 24 * scaleFactor),

                    // Recent Activity
                    _buildActivitySection(isSmallScreen),

                    SizedBox(height: isSmallScreen ? 20 : 24 * scaleFactor),

                    // Action Buttons
                    _buildActionButtons(isSmallScreen),

                    SizedBox(height: isSmallScreen ? 30 : 40 * scaleFactor),
                  ],
                ),
              ),
            ]),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsSection(bool isSmallScreen, bool isLargeScreen) {
    return Container(
      padding: EdgeInsets.all(isSmallScreen ? 16 : 20 * scaleFactor),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 15,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildStatCard(
            icon: Iconsax.shopping_bag,
            value: '12',
            label: 'Orders',
            color: const Color(0xFF6A5AE0),
            isSmallScreen: isSmallScreen,
          ),
          _buildStatCard(
            icon: Iconsax.heart,
            value: '8',
            label: 'Wishlist',
            color: const Color(0xFFFF6B6B),
            isSmallScreen: isSmallScreen,
          ),
          _buildStatCard(
            icon: Iconsax.star,
            value: '4.8',
            label: 'Rating',
            color: const Color(0xFFFFA726),
            isSmallScreen: isSmallScreen,
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard({
    required IconData icon,
    required String value,
    required String label,
    required Color color,
    required bool isSmallScreen,
  }) {
    return Column(
      children: [
        Container(
          width: isSmallScreen ? 44 : 50 * scaleFactor,
          height: isSmallScreen ? 44 : 50 * scaleFactor,
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(
            icon,
            size: isSmallScreen ? 20 : 24 * scaleFactor,
            color: color,
          ),
        ),
        SizedBox(height: isSmallScreen ? 6 : 8 * scaleFactor),
        Text(
          value,
          style: GoogleFonts.poppins(
            fontSize: isSmallScreen ? 14 : 16 * scaleFactor,
            fontWeight: FontWeight.w700,
            color: const Color(0xFF1A1A1A),
          ),
        ),
        Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: isSmallScreen ? 10 : 12 * scaleFactor,
            color: const Color(0xFF666666),
          ),
        ),
      ],
    );
  }

  Widget _buildInfoSection(bool isSmallScreen) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(isSmallScreen ? 16 : 20 * scaleFactor),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 15,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Personal Information',
            style: GoogleFonts.poppins(
              fontSize: isSmallScreen ? 16 : 18 * scaleFactor,
              fontWeight: FontWeight.w700,
              color: const Color(0xFF1A1A1A),
            ),
          ),
          SizedBox(height: isSmallScreen ? 12 : 16 * scaleFactor),
          _buildInfoTile(
            icon: Iconsax.call,
            title: 'Phone Number',
            subtitle: '+1 234 567 890',
            isSmallScreen: isSmallScreen,
          ),
          Divider(
            height: isSmallScreen ? 20 : 24 * scaleFactor,
            color: Colors.grey[200],
          ),
          _buildInfoTile(
            icon: Iconsax.location,
            title: 'Address',
            subtitle: '123 Main Street, City, Country',
            isSmallScreen: isSmallScreen,
          ),
          Divider(
            height: isSmallScreen ? 20 : 24 * scaleFactor,
            color: Colors.grey[200],
          ),
          _buildInfoTile(
            icon: Iconsax.calendar,
            title: 'Member Since',
            subtitle: 'January 2025',
            isSmallScreen: isSmallScreen,
          ),
        ],
      ),
    );
  }

  Widget _buildInfoTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool isSmallScreen,
  }) {
    return Row(
      children: [
        Container(
          width: isSmallScreen ? 40 : 44 * scaleFactor,
          height: isSmallScreen ? 40 : 44 * scaleFactor,
          decoration: BoxDecoration(
            color: const Color(0xFF6A5AE0).withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(
            icon,
            size: isSmallScreen ? 18 : 20 * scaleFactor,
            color: const Color(0xFF6A5AE0),
          ),
        ),
        SizedBox(width: isSmallScreen ? 12 : 16 * scaleFactor),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: GoogleFonts.poppins(
                  fontSize: isSmallScreen ? 11 : 12 * scaleFactor,
                  color: const Color(0xFF666666),
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: 2 * scaleFactor),
              Text(
                subtitle,
                style: GoogleFonts.poppins(
                  fontSize: isSmallScreen ? 13 : 14 * scaleFactor,
                  color: const Color(0xFF1A1A1A),
                  fontWeight: FontWeight.w600,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildActivitySection(bool isSmallScreen) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(isSmallScreen ? 16 : 20 * scaleFactor),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 15,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Iconsax.activity,
                size: isSmallScreen ? 18 : 20 * scaleFactor,
                color: const Color(0xFF6A5AE0),
              ),
              SizedBox(width: isSmallScreen ? 6 : 8 * scaleFactor),
              Text(
                'Recent Activity',
                style: GoogleFonts.poppins(
                  fontSize: isSmallScreen ? 16 : 18 * scaleFactor,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF1A1A1A),
                ),
              ),
              const Spacer(),
              Text(
                'View All',
                style: GoogleFonts.poppins(
                  fontSize: isSmallScreen ? 11 : 12 * scaleFactor,
                  color: const Color(0xFF6A5AE0),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          SizedBox(height: isSmallScreen ? 12 : 16 * scaleFactor),
          _buildActivityItem(
            icon: Iconsax.shop,
            title: 'Order #ORD1001 delivered',
            time: '2 days ago',
            color: Colors.green,
            isSmallScreen: isSmallScreen,
          ),
          _buildActivityItem(
            icon: Iconsax.lock,
            title: 'Password changed',
            time: '5 days ago',
            color: Colors.blue,
            isSmallScreen: isSmallScreen,
          ),
          _buildActivityItem(
            icon: Iconsax.location,
            title: 'Address updated',
            time: '1 week ago',
            color: Colors.orange,
            isSmallScreen: isSmallScreen,
          ),
        ],
      ),
    );
  }

  Widget _buildActivityItem({
    required IconData icon,
    required String title,
    required String time,
    required Color color,
    required bool isSmallScreen,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: isSmallScreen ? 10 : 12 * scaleFactor,
      ),
      child: Row(
        children: [
          Container(
            width: isSmallScreen ? 36 : 40 * scaleFactor,
            height: isSmallScreen ? 36 : 40 * scaleFactor,
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              size: isSmallScreen ? 16 : 18 * scaleFactor,
              color: color,
            ),
          ),
          SizedBox(width: isSmallScreen ? 12 : 16 * scaleFactor),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.poppins(
                    fontSize: isSmallScreen ? 13 : 14 * scaleFactor,
                    color: const Color(0xFF1A1A1A),
                    fontWeight: FontWeight.w500,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 2 * scaleFactor),
                Text(
                  time,
                  style: GoogleFonts.poppins(
                    fontSize: isSmallScreen ? 11 : 12 * scaleFactor,
                    color: const Color(0xFF999999),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons(bool isSmallScreen) {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: () {},
            icon: Icon(
              Iconsax.edit_2,
              size: isSmallScreen ? 18 : 20 * scaleFactor,
            ),
            label: Text(
              'Edit Profile',
              style: GoogleFonts.poppins(
                fontSize: isSmallScreen ? 14 : 16 * scaleFactor,
                fontWeight: FontWeight.w600,
              ),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF6A5AE0),
              foregroundColor: Colors.white,
              padding: EdgeInsets.symmetric(
                vertical: isSmallScreen ? 16 : 18 * scaleFactor,
                horizontal: isSmallScreen ? 20 : 24 * scaleFactor,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              elevation: 2,
            ),
          ),
        ),
        SizedBox(height: isSmallScreen ? 10 : 12 * scaleFactor),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(
            onPressed: () {},
            icon: Icon(
              Iconsax.logout,
              size: isSmallScreen ? 18 : 20 * scaleFactor,
              color: const Color(0xFFFF6B6B),
            ),
            label: Text(
              'Logout',
              style: GoogleFonts.poppins(
                fontSize: isSmallScreen ? 14 : 16 * scaleFactor,
                fontWeight: FontWeight.w600,
                color: const Color(0xFFFF6B6B),
              ),
            ),
            style: OutlinedButton.styleFrom(
              padding: EdgeInsets.symmetric(
                vertical: isSmallScreen ? 16 : 18 * scaleFactor,
                horizontal: isSmallScreen ? 20 : 24 * scaleFactor,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              side: BorderSide(
                color: const Color(0xFFFF6B6B).withOpacity(0.3),
                width: 1,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
