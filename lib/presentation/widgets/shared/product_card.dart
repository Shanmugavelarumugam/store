import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iconsax/iconsax.dart';
import 'package:store/data/models/product_model.dart';

class ProductCard extends StatelessWidget {
  final Product product;
  final double scaleFactor;
  final VoidCallback? onTap;

  const ProductCard({
    super.key,
    required this.product,
    required this.scaleFactor,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Product Image
            Stack(
              children: [
                Container(
                  height: 120 * scaleFactor,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(16),
                      topRight: Radius.circular(16),
                    ),
                    image: DecorationImage(
                      image: NetworkImage(product.image),
                      fit: BoxFit.cover,
                      onError:
                          (_, __) => Container(
                            color: const Color(0xFFF1F5F9),
                            child: Icon(
                              Iconsax.gallery,
                              size: 32 * scaleFactor,
                              color: const Color(0xFF94A3B8),
                            ),
                          ),
                    ),
                  ),
                ),

                // Discount Badge
                if (product.discount != null && product.discount! > 0)
                  Positioned(
                    top: 8 * scaleFactor,
                    left: 8 * scaleFactor,
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 8 * scaleFactor,
                        vertical: 4 * scaleFactor,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFF4757),
                        borderRadius: BorderRadius.circular(6),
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
              ],
            ),

            // Product Details - Use Expanded to constrain content
            Expanded(
              child: Padding(
                padding: EdgeInsets.all(12 * scaleFactor),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Product Name - Constrained to prevent overflow
                    Expanded(
                      flex: 2, // Give more space to the product name
                      child: Text(
                        product.name,
                        style: GoogleFonts.poppins(
                          fontSize: 14 * scaleFactor,
                          fontWeight: FontWeight.w500,
                          color: const Color(0xFF1E293B),
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),

                    SizedBox(height: 4 * scaleFactor),

                    // Price Row
                    Row(
                      children: [
                        Text(
                          '\$${product.price.toStringAsFixed(2)}',
                          style: GoogleFonts.poppins(
                            fontSize: 16 * scaleFactor,
                            fontWeight: FontWeight.w700,
                            color: const Color(0xFF6A5AE0),
                          ),
                        ),

                        if (product.discount != null && product.discount! > 0)
                          Padding(
                            padding: EdgeInsets.only(left: 8 * scaleFactor),
                            child: Text(
                              '\$${(product.price * (1 + product.discount! / 100)).toStringAsFixed(2)}',
                              style: GoogleFonts.poppins(
                                fontSize: 12 * scaleFactor,
                                color: const Color(0xFF94A3B8),
                                decoration: TextDecoration.lineThrough,
                              ),
                            ),
                          ),
                      ],
                    ),

                    SizedBox(height: 4 * scaleFactor),

                    // Rating and Stock
                    Row(
                      children: [
                        // Rating
                        Icon(
                          Iconsax.star1,
                          size: 14 * scaleFactor,
                          color: const Color(0xFFFFA726),
                        ),
                        SizedBox(width: 4 * scaleFactor),
                        Text(
                          product.averageRating.toStringAsFixed(1),
                          style: GoogleFonts.poppins(
                            fontSize: 12 * scaleFactor,
                            color: const Color(0xFF64748B),
                          ),
                        ),

                        SizedBox(width: 8 * scaleFactor),

                        // Stock
                        Icon(
                          Iconsax.box,
                          size: 14 * scaleFactor,
                          color: const Color(0xFF64748B),
                        ),
                        SizedBox(width: 4 * scaleFactor),
                        Text(
                          '${product.stock} left',
                          style: GoogleFonts.poppins(
                            fontSize: 12 * scaleFactor,
                            color: const Color(0xFF64748B),
                          ),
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
