import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:store/presentation/screens/Category/Electronics/electronics_screen.dart';

class CategoryScreen extends StatelessWidget {
  final double scaleFactor;
  const CategoryScreen({super.key, required this.scaleFactor});

  @override
  Widget build(BuildContext context) {
    final categories = [
      {
        'name': 'Electronics',
        'icon': Icons.electrical_services_rounded,
        'gradient': const [Color(0xFF6A5AE0), Color(0xFF9087E5)],
      },
      {
        'name': 'Clothing',
        'icon': Icons.checkroom_rounded,
        'gradient': const [Color(0xFFFF8FA2), Color(0xFFFFB3C0)],
      },
      {
        'name': 'Home & Kitchen',
        'icon': Icons.kitchen_rounded,
        'gradient': const [Color(0xFF5EC9A9), Color(0xFF8DD7C0)],
      },
      {
        'name': 'Beauty',
        'icon': Icons.brush_rounded,
        'gradient': const [Color(0xFFFFB74D), Color(0xFFFFCC80)],
      },
      {
        'name': 'Sports',
        'icon': Icons.sports_basketball_rounded,
        'gradient': const [Color(0xFF4FC3F7), Color(0xFF81D4FA)],
      },
      {
        'name': 'Books',
        'icon': Icons.menu_book_rounded,
        'gradient': const [Color(0xFF9575CD), Color(0xFFB39DDB)],
      },
      {
        'name': 'Toys',
        'icon': Icons.toys_rounded,
        'gradient': const [Color(0xFFFF79A3), Color(0xFFFFA1BD)],
      },
      {
        'name': 'Grocery',
        'icon': Icons.local_grocery_store_rounded,
        'gradient': const [Color(0xFFFFA726), Color(0xFFFFCC80)],
      },
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(20.0 * scaleFactor),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(context),
              SizedBox(height: 28 * scaleFactor),
              Text(
                'Categories',
                style: GoogleFonts.poppins(
                  fontSize: 26 * scaleFactor,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF1A1A1A),
                ),
              ),
              SizedBox(height: 6 * scaleFactor),
              Text(
                'Browse by category',
                style: GoogleFonts.poppins(
                  fontSize: 13 * scaleFactor,
                  color: const Color(0xFF888888),
                ),
              ),
              SizedBox(height: 22 * scaleFactor),
              Expanded(
                child: GridView.builder(
                  physics: const BouncingScrollPhysics(),
                  itemCount: categories.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 20 * scaleFactor,
                    crossAxisSpacing: 20 * scaleFactor,
                    childAspectRatio: 0.99,
                  ),
                  itemBuilder: (context, index) {
                    return _CategoryCard(
                      category: categories[index],
                      scaleFactor: scaleFactor,
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 46 * scaleFactor,
          height: 46 * scaleFactor,
          decoration: BoxDecoration(
            color: const Color(0xFF6A5AE0).withOpacity(0.12),
            shape: BoxShape.circle,
          ),
          child: Icon(
            Icons.person_rounded,
            size: 24 * scaleFactor,
            color: const Color(0xFF6A5AE0),
          ),
        ),
        SizedBox(width: 12 * scaleFactor),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Hello,',
                style: GoogleFonts.poppins(
                  fontSize: 12 * scaleFactor,
                  color: const Color(0xFF888888),
                ),
              ),
              Text(
                'Alex Morgan',
                style: GoogleFonts.poppins(
                  fontSize: 16 * scaleFactor,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF1A1A1A),
                ),
              ),
            ],
          ),
        ),
        Container(
          width: 46 * scaleFactor,
          height: 46 * scaleFactor,
          decoration: const BoxDecoration(
            color: Color(0xFFF5F5F5),
            shape: BoxShape.circle,
          ),
          child: Stack(
            children: [
              Center(
                child: Icon(
                  Icons.notifications_none_rounded,
                  size: 24 * scaleFactor,
                  color: const Color(0xFF1A1A1A),
                ),
              ),
              Positioned(
                right: 11 * scaleFactor,
                top: 11 * scaleFactor,
                child: Container(
                  width: 8 * scaleFactor,
                  height: 8 * scaleFactor,
                  decoration: const BoxDecoration(
                    color: Color(0xFFFF6B6B),
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _CategoryCard extends StatelessWidget {
  final Map<String, dynamic> category;
  final double scaleFactor;

  const _CategoryCard({required this.category, required this.scaleFactor});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(24 * scaleFactor),
      onTap: () {
        final name = category['name'] as String;

        if (name == 'Electronics') {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const ElectronicsScreen()),
          );
        } else {
          // For now, show a message until those screens are added
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('$name page is not available yet')),
          );
        }
      },
      child: Ink(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24 * scaleFactor),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: category['gradient'] as List<Color>,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 18 * scaleFactor,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Padding(
          padding: EdgeInsets.all(18 * scaleFactor),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: EdgeInsets.all(12 * scaleFactor),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.20),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  category['icon'] as IconData,
                  size: 28 * scaleFactor,
                  color: Colors.white,
                ),
              ),
              const Spacer(),
              Text(
                category['name'] as String,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.poppins(
                  fontSize: 17 * scaleFactor,
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 4 * scaleFactor),
              Text(
                'Explore',
                style: GoogleFonts.poppins(
                  fontSize: 12 * scaleFactor,
                  color: Colors.white.withOpacity(0.82),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
