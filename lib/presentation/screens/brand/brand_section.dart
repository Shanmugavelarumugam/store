import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:store/bloc/brand/brand_bloc.dart';
import 'package:store/bloc/brand/brand_event.dart';
import 'package:store/bloc/brand/brand_state.dart';
import 'package:store/data/models/brand_model.dart';
import 'package:store/data/repositories/brand_repository.dart';
import 'package:store/presentation/screens/brand/brand_details.dart';

class BrandSection extends StatelessWidget {
  final double scaleFactor;
  const BrandSection({super.key, required this.scaleFactor});

  @override
  Widget build(BuildContext context) {
    print("🔄 Building BrandSection with scaleFactor: $scaleFactor");

    return BlocProvider(
      create: (_) {
        print("📦 Creating BrandBloc and loading brands...");
        return BrandBloc(repository: BrandRepository())..add(LoadBrands());
      },
      child: BlocBuilder<BrandBloc, BrandState>(
        builder: (context, state) {
          print("👀 Current BrandState: $state");

          if (state is BrandLoading) {
            print("⏳ Loading brands...");
            return _buildLoadingState(scaleFactor);
          } else if (state is BrandLoaded) {
            final brands = state.brands;
            print("✅ Brands loaded: ${brands.length} items");
            if (brands.isEmpty) {
              print("⚠️ No brands found!");
              return const SizedBox.shrink();
            }
            return _buildBrandsGrid(brands, scaleFactor, context);
          } else if (state is BrandError) {
            print("❌ Error loading brands: ${state.message}");
            return _buildErrorState(state, scaleFactor, context);
          }
          print("ℹ️ Default state (shrink)");
          return const SizedBox.shrink();
        },
      ),
    );
  }

  Widget _buildLoadingState(double scaleFactor) {
    print("📡 Building loading state widget...");
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 20 * scaleFactor),
      child: Center(
        child: CircularProgressIndicator(
          strokeWidth: 2,
          valueColor: AlwaysStoppedAnimation<Color>(const Color(0xFF6A5AE0)),
        ),
      ),
    );
  }

  Widget _buildBrandsGrid(
    List<Brand> brands,
    double scaleFactor,
    BuildContext context,
  ) {
    print("🛒 Building brands grid with ${brands.length} items...");
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16 * scaleFactor),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section Header
          Padding(
            padding: EdgeInsets.symmetric(vertical: 16 * scaleFactor),
            child: Row(
              children: [
                Text(
                  "Featured Brands",
                  style: GoogleFonts.poppins(
                    fontSize: 18 * scaleFactor,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF1E293B),
                  ),
                ),
                const Spacer(),
                GestureDetector(
                  onTap: () {
                    print("👉 See all tapped");
                    // Navigate to all brands screen
                  },
                  child: Text(
                    "See all",
                    style: GoogleFonts.poppins(
                      fontSize: 14 * scaleFactor,
                      fontWeight: FontWeight.w500,
                      color: const Color(0xFF6A5AE0),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Brands Grid - Fixed 2 items per row
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: brands.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 16 * scaleFactor,
              crossAxisSpacing: 16 * scaleFactor,
              childAspectRatio: 0.85,
            ),
            itemBuilder: (context, index) {
              final brand = brands[index];
              print(
                "🖼️ Building card for brand: ${brand.name} (id: ${brand.id})",
              );
              return _buildBrandCard(brand, scaleFactor, context);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildBrandCard(
    Brand brand,
    double scaleFactor,
    BuildContext context,
  ) {
    return GestureDetector(
      onTap: () {
        print("📲 Brand tapped: ${brand.name} (id: ${brand.id})");
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => BrandDetailScreen(brandId: brand.id),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 6,
              offset: const Offset(0, 2),
              spreadRadius: 1,
            ),
          ],
          border: Border.all(color: const Color(0xFFE2E8F0), width: 1),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Brand Logo
            Container(
              width: 70 * scaleFactor,
              height: 70 * scaleFactor,
              margin: EdgeInsets.all(12 * scaleFactor),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 4,
                    offset: const Offset(0, 1),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.network(
                  brand.logo,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) {
                    print("⚠️ Failed to load logo for ${brand.name}");
                    return Center(
                      child: Icon(
                        Icons.business_rounded,
                        size: 30 * scaleFactor,
                        color: const Color(0xFF94A3B8),
                      ),
                    );
                  },
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return Center(
                      child: CircularProgressIndicator(
                        strokeWidth: 1.5,
                        value:
                            loadingProgress.expectedTotalBytes != null
                                ? loadingProgress.cumulativeBytesLoaded /
                                    loadingProgress.expectedTotalBytes!
                                : null,
                        color: const Color(0xFF6A5AE0).withOpacity(0.5),
                      ),
                    );
                  },
                ),
              ),
            ),

            // Brand Name
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 8 * scaleFactor),
              child: Text(
                brand.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  fontSize: 14 * scaleFactor,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF1E293B),
                ),
              ),
            ),

            SizedBox(height: 8 * scaleFactor),
          ],
        ),
      ),
    );
  }

  Widget _buildErrorState(
    BrandError state,
    double scaleFactor,
    BuildContext context,
  ) {
    print("🚨 Building error state widget...");
    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: 16 * scaleFactor,
        vertical: 20 * scaleFactor,
      ),
      padding: EdgeInsets.all(16 * scaleFactor),
      decoration: BoxDecoration(
        color: const Color(0xFFFEF2F2),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFFECACA), width: 1),
      ),
      child: Column(
        children: [
          Icon(
            Icons.error_outline_rounded,
            size: 32 * scaleFactor,
            color: const Color(0xFFDC2626),
          ),
          SizedBox(height: 12 * scaleFactor),
          Text(
            "Failed to load brands",
            style: GoogleFonts.poppins(
              fontSize: 14 * scaleFactor,
              fontWeight: FontWeight.w600,
              color: const Color(0xFFDC2626),
            ),
          ),
          SizedBox(height: 8 * scaleFactor),
          Text(
            state.message,
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              fontSize: 12 * scaleFactor,
              color: const Color(0xFF7C2D12),
            ),
          ),
          SizedBox(height: 12 * scaleFactor),
          ElevatedButton(
            onPressed: () {
              print("🔁 Retry loading brands...");
              context.read<BrandBloc>().add(LoadBrands());
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFDC2626),
              foregroundColor: Colors.white,
              padding: EdgeInsets.symmetric(
                horizontal: 16 * scaleFactor,
                vertical: 8 * scaleFactor,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: Text(
              "Try Again",
              style: GoogleFonts.poppins(
                fontSize: 12 * scaleFactor,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
