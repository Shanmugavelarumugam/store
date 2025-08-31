import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:store/data/models/brand_model.dart';
import 'package:store/data/models/product_model.dart';
import 'package:store/data/repositories/brand_repository.dart';
import 'package:store/presentation/widgets/shared/product_card.dart';
import 'package:store/presentation/widgets/shared/error_state.dart';
import 'package:store/presentation/widgets/shared/loading_state.dart';

class BrandDetailScreen extends StatelessWidget {
  final int brandId;
  const BrandDetailScreen({super.key, required this.brandId});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 360;
    final scaleFactor = screenWidth / 390;

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: Text(
          "Brand Details",
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w600,
            fontSize: 18 * scaleFactor,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: const Color(0xFF1E293B),
        centerTitle: true,
      ),
      body: FutureBuilder(
        future: BrandRepository().getBrandById(brandId),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const LoadingState(message: "Loading brand details...");
          } else if (snapshot.hasError) {
            return ErrorState(
              message: "Failed to load brand details",
              onRetry:
                  () => Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => BrandDetailScreen(brandId: brandId),
                    ),
                  ),
            );
          } else if (snapshot.hasData) {
            final brand = snapshot.data!;
            return _buildBrandContent(brand, scaleFactor, context);
          }
          return const ErrorState(message: "Brand not found");
        },
      ),
    );
  }

  Widget _buildBrandContent(
    Brand brand,
    double scaleFactor,
    BuildContext context,
  ) {
    return CustomScrollView(
      slivers: [
        // Brand Header Section
        SliverToBoxAdapter(
          child: Container(
            margin: EdgeInsets.all(16 * scaleFactor),
            padding: EdgeInsets.all(20 * scaleFactor),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Brand Logo
                Container(
                  width: 80 * scaleFactor,
                  height: 80 * scaleFactor,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                    image: DecorationImage(
                      image: NetworkImage(brand.logo),
                      fit: BoxFit.contain,
                      onError:
                          (_, __) => Container(
                            color: const Color(0xFFF1F5F9),
                            child: Icon(
                              Icons.business_rounded,
                              size: 40 * scaleFactor,
                              color: const Color(0xFF64748B),
                            ),
                          ),
                    ),
                  ),
                ),
                SizedBox(height: 16 * scaleFactor),

                // Brand Name
                Text(
                  brand.name,
                  style: GoogleFonts.poppins(
                    fontSize: 24 * scaleFactor,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF1E293B),
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 8 * scaleFactor),

                // Brand Description
                Text(
                  brand.description,
                  style: GoogleFonts.poppins(
                    fontSize: 14 * scaleFactor,
                    color: const Color(0xFF64748B),
                    height: 1.5,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 16 * scaleFactor),

                // Action Buttons
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildActionButton(
                      Icons.share_rounded,
                      "Share",
                      scaleFactor,
                      () => _shareBrand(context, brand),
                    ),
                    _buildActionButton(
                      Icons.delete_rounded,
                      "Delete",
                      scaleFactor,
                      () => _deleteBrand(context, brand),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),

        // Products Section Header
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: 20 * scaleFactor,
              vertical: 16 * scaleFactor,
            ),
            child: Text(
              "Products by ${brand.name}",
              style: GoogleFonts.poppins(
                fontSize: 18 * scaleFactor,
                fontWeight: FontWeight.w600,
                color: const Color(0xFF1E293B),
              ),
            ),
          ),
        ),

        // Products Grid
        FutureBuilder<List<Product>>(
          future: BrandRepository().getProductsByBrand(brandId),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.all(40 * scaleFactor),
                  child: const LoadingState(message: "Loading products..."),
                ),
              );
            } else if (snapshot.hasError) {
              return SliverToBoxAdapter(
                child: ErrorState(
                  message: "Failed to load products",
                  onRetry:
                      () => Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder:
                              (context) => BrandDetailScreen(brandId: brandId),
                        ),
                      ),
                ),
              );
            } else if (snapshot.hasData && snapshot.data!.isEmpty) {
              return SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.all(40 * scaleFactor),
                  child: Column(
                    children: [
                      Icon(
                        Icons.inventory_2_rounded,
                        size: 60 * scaleFactor,
                        color: const Color(0xFFCBD5E1),
                      ),
                      SizedBox(height: 16 * scaleFactor),
                      Text(
                        "No products found",
                        style: GoogleFonts.poppins(
                          fontSize: 16 * scaleFactor,
                          color: const Color(0xFF64748B),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            } else if (snapshot.hasData) {
              final products = snapshot.data!;
              return SliverPadding(
                padding: EdgeInsets.symmetric(horizontal: 16 * scaleFactor),
                sliver: SliverGrid(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12 * scaleFactor,
                    mainAxisSpacing: 12 * scaleFactor,
                    childAspectRatio: 0.75,
                  ),
                  delegate: SliverChildBuilderDelegate((context, index) {
                    return ProductCard(
                      product: products[index],
                      scaleFactor: scaleFactor,
                    );
                  }, childCount: products.length),
                ),
              );
            }
            return const SliverToBoxAdapter(child: SizedBox.shrink());
          },
        ),

        // Bottom Padding
        SliverToBoxAdapter(child: SizedBox(height: 20 * scaleFactor)),
      ],
    );
  }

  Widget _buildActionButton(
    IconData icon,
    String label,
    double scaleFactor,
    VoidCallback onPressed,
  ) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor:
            label == "Delete"
                ? const Color(0xFFFF4757).withOpacity(0.1)
                : const Color(0xFF6A5AE0).withOpacity(0.1),
        foregroundColor:
            label == "Delete"
                ? const Color(0xFFFF4757)
                : const Color(0xFF6A5AE0),
        padding: EdgeInsets.symmetric(
          horizontal: 16 * scaleFactor,
          vertical: 10 * scaleFactor,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 0,
      ),
      icon: Icon(icon, size: 18 * scaleFactor),
      label: Text(
        label,
        style: GoogleFonts.poppins(
          fontSize: 14 * scaleFactor,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  void _shareBrand(BuildContext context, Brand brand) {
    // Implement share functionality
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("Sharing ${brand.name}", style: GoogleFonts.poppins()),
        backgroundColor: const Color(0xFF6A5AE0),
      ),
    );
  }

  void _deleteBrand(BuildContext context, Brand brand) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder:
          (context) => AlertDialog(
            title: Text(
              "Delete Brand",
              style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
            ),
            content: Text(
              "Are you sure you want to delete ${brand.name}? This action cannot be undone.",
              style: GoogleFonts.poppins(),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: Text(
                  "Cancel",
                  style: GoogleFonts.poppins(color: const Color(0xFF64748B)),
                ),
              ),
              ElevatedButton(
                onPressed: () => Navigator.pop(context, true),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFF4757),
                ),
                child: Text("Delete", style: GoogleFonts.poppins()),
              ),
            ],
          ),
    );

    if (confirmed == true) {
      try {
        await BrandRepository().deleteBrand(brand.id);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              "${brand.name} deleted successfully",
              style: GoogleFonts.poppins(),
            ),
            backgroundColor: const Color(0xFF00B894),
          ),
        );
        Navigator.pop(context);
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              "Failed to delete brand: $e",
              style: GoogleFonts.poppins(),
            ),
            backgroundColor: const Color(0xFFFF4757),
          ),
        );
      }
    }
  }
}
