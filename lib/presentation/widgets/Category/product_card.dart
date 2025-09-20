import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:store/data/models/product_model.dart';

class ProductCard extends StatelessWidget {
  final Product product;
  final int userId;

  const ProductCard({super.key, required this.product, required this.userId});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final scaleFactor = screenWidth / 390;

    return SizedBox(
      height: 260 * scaleFactor, // Fixed total height for the card
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20 * scaleFactor),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF6A5AE0).withOpacity(0.1),
              blurRadius: 15 * scaleFactor,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            // Product Image with Badges
            Stack(
              children: [
                // Product Image
                ClipRRect(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20 * scaleFactor),
                    topRight: Radius.circular(20 * scaleFactor),
                  ),
                  child: Container(
                    height: 140 * scaleFactor,
                    width: double.infinity,
                    color: const Color(0xFFF8FAFC),
                    child: Image.network(
                      product.image,
                      fit: BoxFit.cover,
                      loadingBuilder: (context, child, loadingProgress) {
                        if (loadingProgress == null) return child;
                        return Center(
                          child: CircularProgressIndicator(
                            value:
                                loadingProgress.expectedTotalBytes != null
                                    ? loadingProgress.cumulativeBytesLoaded /
                                        loadingProgress.expectedTotalBytes!
                                    : null,
                            strokeWidth: 2,
                            color: const Color(0xFF6A5AE0),
                          ),
                        );
                      },
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          color: const Color(0xFFF1F5F9),
                          child: Icon(
                            Icons.image_not_supported_outlined,
                            size: 40 * scaleFactor,
                            color: const Color(0xFF94A3B8),
                          ),
                        );
                      },
                    ),
                  ),
                ),

                // Discount Badge
                if (product.discount > 0)
                  Positioned(
                    top: 12 * scaleFactor,
                    left: 12 * scaleFactor,
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 8 * scaleFactor,
                        vertical: 4 * scaleFactor,
                      ),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFFFF4757), Color(0xFFFF6B81)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(8 * scaleFactor),
                      ),
                      child: Text(
                        '-${product.discount}%',
                        style: GoogleFonts.poppins(
                          fontSize: 10 * scaleFactor,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),

                // Favorite Button
                Positioned(
                  top: 12 * scaleFactor,
                  right: 12 * scaleFactor,
                  child: Container(
                    width: 30 * scaleFactor,
                    height: 30 * scaleFactor,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8 * scaleFactor),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 4,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Icon(
                      Icons.favorite_border,
                      size: 16 * scaleFactor,
                      color: const Color(0xFF64748B),
                    ),
                  ),
                ),
              ],
            ),

            // Product Details
            Expanded(
              child: Padding(
                padding: EdgeInsets.all(12 * scaleFactor),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Product Name
                    Text(
                      product.name,
                      style: GoogleFonts.poppins(
                        fontSize: 14 * scaleFactor,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF1E293B),
                        height: 1.3,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),

                    // Rating and Sold Count
                    Row(
                      children: [
                        // Star Rating
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 6 * scaleFactor,
                            vertical: 2 * scaleFactor,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFA726).withOpacity(0.1),
                            borderRadius: BorderRadius.circular(
                              4 * scaleFactor,
                            ),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                Icons.star_rounded,
                                size: 12 * scaleFactor,
                                color: const Color(0xFFFFA726),
                              ),
                              SizedBox(width: 2 * scaleFactor),
                              Text(
                                product.averageRating.toStringAsFixed(1),
                                style: GoogleFonts.poppins(
                                  fontSize: 10 * scaleFactor,
                                  fontWeight: FontWeight.w600,
                                  color: const Color(0xFFFFA726),
                                ),
                              ),
                            ],
                          ),
                        ),

                        SizedBox(width: 6 * scaleFactor),

                        // Sold Count
                        Expanded(
                          child: Text(
                            "${product.soldCount} sold",
                            style: GoogleFonts.poppins(
                              fontSize: 10 * scaleFactor,
                              color: const Color(0xFF64748B),
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),

                    // Price and Add to Cart Button
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Price Column
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              "₹${product.price.toStringAsFixed(2)}",
                              style: GoogleFonts.poppins(
                                fontSize: 15 * scaleFactor,
                                fontWeight: FontWeight.w700,
                                color: const Color(0xFF6A5AE0),
                              ),
                            ),
                            if (product.discount > 0)
                              Text(
                                "₹${(product.price / (1 - product.discount / 100)).toStringAsFixed(2)}",
                                style: GoogleFonts.poppins(
                                  fontSize: 11 * scaleFactor,
                                  color: const Color(0xFF94A3B8),
                                  decoration: TextDecoration.lineThrough,
                                ),
                              ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
