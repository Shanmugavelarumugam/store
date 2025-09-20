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
    final scaleFactor = screenWidth / 390;

    print("📌 Building BrandDetailScreen for brandId: $brandId");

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
          print("🔄 Brand FutureBuilder state: ${snapshot.connectionState}");
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const LoadingState(message: "Loading brand details...");
          } else if (snapshot.hasError) {
            print("❌ Error loading brand: ${snapshot.error}");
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
            print("✅ Brand loaded: ${brand.name}");
            return _buildBrandContent(brand, scaleFactor, context);
          }
          print("⚠️ No brand data found");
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
    print("📦 Building brand content for: ${brand.name}");

    return CustomScrollView(
      slivers: [
        // Brand Header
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
                  width: 100 * scaleFactor,
                  height: 100 * scaleFactor,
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
                          (_, __) => const Icon(
                            Icons.business_rounded,
                            size: 40,
                            color: Color(0xFF64748B),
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

                // Share Button
                Center(
                  child: _buildShareButton(
                    scaleFactor,
                    () => _shareBrand(context, brand),
                  ),
                ),
              ],
            ),
          ),
        ),

        // Products Header
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: 20 * scaleFactor,
              vertical: 16 * scaleFactor,
            ),
            child: Row(
              children: [
                Text(
                  "Products by ${brand.name}",
                  style: GoogleFonts.poppins(
                    fontSize: 18 * scaleFactor,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF1E293B),
                  ),
                ),
                const Spacer(),
              ],
            ),
          ),
        ),

        // Products Grid or Empty State
        FutureBuilder<List<Product>>(
          future: BrandRepository().getProductsByBrand(brandId),
          builder: (context, snapshot) {
            print(
              "🔄 Products FutureBuilder state: ${snapshot.connectionState}",
            );
            if (snapshot.connectionState == ConnectionState.waiting) {
              return SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.all(40 * scaleFactor),
                  child: const LoadingState(message: "Loading products..."),
                ),
              );
            } else if (snapshot.hasError) {
              print("❌ Error loading products: ${snapshot.error}");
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
            } else if (snapshot.hasData) {
              final products = snapshot.data!;
              print(
                "✅ Loaded ${products.length} products for brand: ${brand.name}",
              );
              if (products.isEmpty) {
                print("⚠️ No products found for brand: ${brand.name}");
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
                        SizedBox(height: 8 * scaleFactor),
                        Text(
                          "Check back later for new arrivals",
                          style: GoogleFonts.poppins(
                            fontSize: 14 * scaleFactor,
                            color: const Color(0xFF94A3B8),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }

              // ✅ Products Grid
              return SliverPadding(
                padding: EdgeInsets.symmetric(horizontal: 16 * scaleFactor),
                sliver: SliverGrid(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12 * scaleFactor,
                    mainAxisSpacing: 12 * scaleFactor,
                    childAspectRatio: 0.72,
                  ),
                  delegate: SliverChildBuilderDelegate((context, index) {
                    print("🛒 Building product card: ${products[index].name}");
                    return ProductCard(
                      product: products[index],
                      scaleFactor: scaleFactor,
                    );
                  }, childCount: products.length),
                ),
              );
            }
            print("⚠️ No product snapshot data");
            return const SliverToBoxAdapter(child: SizedBox.shrink());
          },
        ),

        // Bottom Padding
        SliverToBoxAdapter(child: SizedBox(height: 20 * scaleFactor)),
      ],
    );
  }

  Widget _buildShareButton(double scaleFactor, VoidCallback onPressed) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF6A5AE0).withOpacity(0.1),
        foregroundColor: const Color(0xFF6A5AE0),
        padding: EdgeInsets.symmetric(
          horizontal: 20 * scaleFactor,
          vertical: 12 * scaleFactor,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 0,
      ),
      icon: Icon(Icons.share_rounded, size: 18 * scaleFactor),
      label: Text(
        "Share Brand",
        style: GoogleFonts.poppins(
          fontSize: 14 * scaleFactor,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  void _shareBrand(BuildContext context, Brand brand) {
    print("📤 Sharing brand: ${brand.name}");
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("Sharing ${brand.name}", style: GoogleFonts.poppins()),
        backgroundColor: const Color(0xFF6A5AE0),
        duration: const Duration(seconds: 2),
      ),
    );
  }
}
