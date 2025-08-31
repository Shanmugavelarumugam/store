import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:store/data/models/product_model.dart';
import 'package:store/data/models/brand_model.dart';
import 'package:store/data/repositories/brand_repository.dart';
import 'product_detail_extras.dart';

class ProductDetailSections extends StatelessWidget {
  final Product product;
  final BrandRepository brandRepository = BrandRepository();

  ProductDetailSections({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ✅ Brand + Name
            FutureBuilder<Brand?>(
              future:
                  product.brandId != null
                      ? brandRepository.getBrandById(product.brandId!)
                      : null,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Text(
                    "Loading brand...",
                    style: GoogleFonts.poppins(color: const Color(0xFF6A5AE0)),
                  );
                } else if (snapshot.hasError) {
                  return Text(
                    "Brand unavailable",
                    style: GoogleFonts.poppins(color: const Color(0xFF6A5AE0)),
                  );
                } else if (snapshot.hasData && snapshot.data != null) {
                  return Text(
                    snapshot.data!.name,
                    style: GoogleFonts.poppins(color: const Color(0xFF6A5AE0)),
                  );
                } else {
                  return Text(
                    "Unknown",
                    style: GoogleFonts.poppins(color: const Color(0xFF6A5AE0)),
                  );
                }
              },
            ),

            const SizedBox(height: 4),
            Text(
              product.name,
              style: GoogleFonts.poppins(
                fontSize: 24,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 16),

            // Price
            _priceSection(product),
            const SizedBox(height: 24),

            // ✅ Description
            Text(
              "Description",
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              product.description,
              style: GoogleFonts.poppins(color: const Color(0xFF666666)),
            ),
            const SizedBox(height: 24),

            // ✅ Product Details
            _productDetails(product),
            const SizedBox(height: 24),

            // ✅ Delivery Info
            const DeliveryInfo(),
          ],
        ),
      ),
    );
  }

  /// --- Price Section ---
  Widget _priceSection(Product product) {
    return Text(
      "\$${product.price.toStringAsFixed(2)}",
      style: GoogleFonts.poppins(
        fontSize: 28,
        fontWeight: FontWeight.bold,
        color: const Color(0xFF6A5AE0),
      ),
    );
  }

  /// --- Product Details Section ---
  Widget _productDetails(Product product) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Product Details",
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 12),

          // ✅ Show Brand Name
          FutureBuilder<Brand?>(
            future:
                product.brandId != null
                    ? brandRepository.getBrandById(product.brandId!)
                    : null,
            builder: (context, snapshot) {
              String brandName = "Not Specified";
              if (snapshot.connectionState == ConnectionState.done &&
                  snapshot.hasData &&
                  snapshot.data != null) {
                brandName = snapshot.data!.name;
              }
              return _item("Brand", brandName);
            },
          ),

          _item("Category", product.category),
          _item("Subcategory", product.subcategory),
        ],
      ),
    );
  }

  Widget _item(String title, String value) => Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Text(
        title,
        style: GoogleFonts.poppins(
          fontSize: 14,
          color: const Color(0xFF666666),
        ),
      ),
      Text(value, style: GoogleFonts.poppins(fontSize: 14)),
    ],
  );
}
