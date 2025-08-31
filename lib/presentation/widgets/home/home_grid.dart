import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:store/bloc/product/product_bloc.dart';
import 'package:store/bloc/product/product_event.dart';
import 'package:store/bloc/product/product_state.dart';
import 'package:store/bloc/wishlist/wishlist_bloc.dart';
import 'package:store/bloc/wishlist/wishlist_event.dart';
import 'package:store/bloc/wishlist/wishlist_state.dart';
import 'package:store/data/models/product_model.dart';
import 'package:store/presentation/screens/brand/brand_section.dart';
import 'package:store/presentation/screens/product/product_detail_screen.dart';
import 'dart:math';
import 'package:shimmer/shimmer.dart';

// Separate widget for the wishlist icon to minimize rebuilds
class WishlistIcon extends StatelessWidget {
  final Product product;
  final double scaleFactor;

  const WishlistIcon({
    super.key,
    required this.product,
    required this.scaleFactor,
  });

  Future<int?> _getUserId() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt('user_id');
  }

  @override
  Widget build(BuildContext context) {
    return BlocSelector<WishlistBloc, WishlistState, bool>(
      selector: (state) {
        if (state is WishlistLoaded) {
          return state.wishlist.any(
            (item) => item["product"]["id"] == product.id,
          );
        }
        return false;
      },
      builder: (context, isInWishlist) {
        return GestureDetector(
          onTap: () async {
            final userId = await _getUserId();
            if (userId == null) return;

            if (isInWishlist) {
              context.read<WishlistBloc>().add(
                RemoveWishlistItem(userId, product.id),
              );
            } else {
              context.read<WishlistBloc>().add(
                AddWishlistItem(userId, product.id),
              );
            }
          },
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 250),
            transitionBuilder:
                (child, animation) =>
                    ScaleTransition(scale: animation, child: child),
            child: Icon(
              isInWishlist
                  ? Icons.favorite_rounded
                  : Icons.favorite_border_rounded,
              key: ValueKey<bool>(isInWishlist),
              size: 16 * scaleFactor,
              color: isInWishlist ? Colors.red : const Color(0xFF666666),
            ),
          ),
        );
      },
    );
  }
}

// Extracted ProductCard widget for better performance
class ProductCard extends StatelessWidget {
  final Product product;
  final double scaleFactor;

  const ProductCard({
    super.key,
    required this.product,
    required this.scaleFactor,
  });

  int _generateRandomReviews() => Random().nextInt(200) + 30;

  Widget _buildPriceRow(Product product, int discount) {
    final currentPrice = '\$${product.price.toStringAsFixed(2)}';
    if (discount > 0) {
      final originalPrice =
          '\$${(product.price * (1 + discount / 100)).toStringAsFixed(2)}';
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            currentPrice,
            style: GoogleFonts.poppins(
              fontSize: 14 * scaleFactor,
              fontWeight: FontWeight.w700,
              color: const Color(0xFF6A5AE0),
            ),
          ),
          SizedBox(height: 2 * scaleFactor),
          Text(
            originalPrice,
            style: GoogleFonts.poppins(
              fontSize: 11 * scaleFactor,
              color: const Color(0xFF999999),
              decoration: TextDecoration.lineThrough,
            ),
          ),
        ],
      );
    } else {
      return Text(
        currentPrice,
        style: GoogleFonts.poppins(
          fontSize: 14 * scaleFactor,
          fontWeight: FontWeight.w700,
          color: const Color(0xFF6A5AE0),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final discount = product.discount ?? 0;
    final rating = product.averageRating > 0 ? product.averageRating : 4.5;
    final brandName =
        product.brandId != null ? "Brand #${product.brandId}" : "Generic";

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder:
                (_) => BlocProvider.value(
                  value: context.read<ProductBloc>(),
                  child: ProductDetailScreen(productId: product.id),
                ),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Container(
                  height: 110 * scaleFactor,
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(16),
                    ),
                    image: DecorationImage(
                      image: NetworkImage(product.image),
                      fit: BoxFit.cover,
                      onError:
                          (_, __) => Container(
                            color: const Color(0xFFF5F5F5),
                            child: Icon(
                              Icons.image_not_supported_rounded,
                              size: 32 * scaleFactor,
                              color: const Color(0xFFCCCCCC),
                            ),
                          ),
                    ),
                  ),
                ),
                // Wishlist button
                Positioned(
                  top: 6,
                  right: 6,
                  child: Container(
                    width: 28 * scaleFactor,
                    height: 28 * scaleFactor,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.9),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 6,
                          offset: const Offset(0, 1),
                        ),
                      ],
                    ),
                    child: WishlistIcon(
                      product: product,
                      scaleFactor: scaleFactor,
                    ),
                  ),
                ),

                // Discount badge
                if (discount > 0)
                  Positioned(
                    top: 6,
                    left: 6,
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 6 * scaleFactor,
                        vertical: 3 * scaleFactor,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFF6B6B),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        '-$discount%',
                        style: GoogleFonts.poppins(
                          fontSize: 9 * scaleFactor,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            Expanded(
              child: Padding(
                padding: EdgeInsets.all(10 * scaleFactor),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Brand
                    Text(
                      brandName,
                      style: GoogleFonts.poppins(
                        fontSize: 10 * scaleFactor,
                        fontWeight: FontWeight.w500,
                        color: const Color(0xFF6A5AE0),
                        letterSpacing: 0.5,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: 2 * scaleFactor),
                    // Product name
                    Text(
                      product.name,
                      style: GoogleFonts.poppins(
                        fontSize: 12 * scaleFactor,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF1A1A1A),
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: 4 * scaleFactor),
                    // Rating + reviews
                    Row(
                      children: [
                        Icon(
                          Icons.star_rounded,
                          size: 12 * scaleFactor,
                          color: const Color(0xFFFFA726),
                        ),
                        SizedBox(width: 3 * scaleFactor),
                        Text(
                          rating.toStringAsFixed(1),
                          style: GoogleFonts.poppins(
                            fontSize: 11 * scaleFactor,
                            fontWeight: FontWeight.w500,
                            color: const Color(0xFF666666),
                          ),
                        ),
                        SizedBox(width: 3 * scaleFactor),
                        Text(
                          '(${_generateRandomReviews()})',
                          style: GoogleFonts.poppins(
                            fontSize: 10 * scaleFactor,
                            color: const Color(0xFF999999),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 6 * scaleFactor),
                    // Price row
                    _buildPriceRow(product, discount.toInt()),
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

class HomeGrid extends StatefulWidget {
  final double scaleFactor;
  const HomeGrid({super.key, required this.scaleFactor});

  @override
  State<HomeGrid> createState() => _HomeGridState();
}

class _HomeGridState extends State<HomeGrid> {
  bool _hasLoaded = false;

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<ProductBloc>();

    return BlocBuilder<ProductBloc, ProductState>(
      buildWhen: (previous, current) {
        // Only rebuild when product list changes
        return current is ProductLoading ||
            current is ProductLoaded ||
            current is ProductError;
      },
      builder: (context, state) {
        if (state is ProductLoading) {
          return _buildLoadingState();
        } else if (state is ProductLoaded) {
          return _buildProductSections(state.products);
        } else if (state is ProductError) {
          return _buildErrorState(state.message);
        }

        // fallback
        if (bloc.allProducts.isNotEmpty) {
          return _buildProductSections(bloc.allProducts);
        }
        return const SizedBox();
      },
    );

  }

 Widget _buildProductSections(List<Product> products) {
    final featuredProducts =
        products.length > 4 ? products.sublist(0, 4) : products;
    final popularProducts =
        products.length > 8 ? products.sublist(4, 8) : products;

    return RefreshIndicator(
      onRefresh: () async {
        context.read<ProductBloc>().add(LoadProducts());
      },
      color: const Color(0xFF6A5AE0),
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.all(16 * widget.scaleFactor),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeroBanner(),
            SizedBox(height: 24 * widget.scaleFactor),
            if (featuredProducts.isNotEmpty)
              _buildSection('⭐ Featured', featuredProducts),
            if (popularProducts.isNotEmpty)
              _buildSection('🔥 Popular', popularProducts),
            _buildSection('🛍️ All Products', products),

            // 👇 Add brand section here
            SizedBox(height: 24 * widget.scaleFactor),
            BrandSection(scaleFactor: widget.scaleFactor),
          ],
        ),
      ),
    );
  }


  Widget _buildLoadingState() {
    return Padding(
      padding: EdgeInsets.all(16 * widget.scaleFactor),
      child: GridView.builder(
        shrinkWrap: true,
        itemCount: 6, // number of shimmer placeholders
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12 * widget.scaleFactor,
          mainAxisSpacing: 12 * widget.scaleFactor,
          childAspectRatio: 0.76,
        ),
        itemBuilder: (_, __) {
          return Shimmer.fromColors(
            baseColor: Colors.grey.shade300,
            highlightColor: Colors.grey.shade100,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Image placeholder
                  Container(
                    height: 110 * widget.scaleFactor,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(16),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.all(10 * widget.scaleFactor),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(height: 10, width: 60, color: Colors.white),
                          SizedBox(height: 8 * widget.scaleFactor),
                          Container(
                            height: 12,
                            width: double.infinity,
                            color: Colors.white,
                          ),
                          SizedBox(height: 6 * widget.scaleFactor),
                          Container(height: 12, width: 40, color: Colors.white),
                          SizedBox(height: 6 * widget.scaleFactor),
                          Container(height: 14, width: 80, color: Colors.white),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildErrorState(String message) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.error_outline_rounded,
            size: 48 * widget.scaleFactor,
            color: const Color(0xFFFF6B6B),
          ),
          SizedBox(height: 16 * widget.scaleFactor),
          Text(
            'Oops! Something went wrong',
            style: GoogleFonts.poppins(
              fontSize: 16 * widget.scaleFactor,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF1A1A1A),
            ),
          ),
          SizedBox(height: 8 * widget.scaleFactor),
          Text(
            message,
            style: GoogleFonts.poppins(
              fontSize: 14 * widget.scaleFactor,
              color: const Color(0xFF666666),
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 16 * widget.scaleFactor),
          ElevatedButton(
            onPressed: () => context.read<ProductBloc>().add(LoadProducts()),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF6A5AE0),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              padding: EdgeInsets.symmetric(
                horizontal: 24 * widget.scaleFactor,
                vertical: 12 * widget.scaleFactor,
              ),
            ),
            child: Text(
              'Try Again',
              style: GoogleFonts.poppins(
                fontSize: 14 * widget.scaleFactor,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeroBanner() {
    return Container(
      width: double.infinity,
      height: 140 * widget.scaleFactor,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF6A5AE0), Color(0xFF9087E5)],
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF6A5AE0).withOpacity(0.3),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            right: -15,
            bottom: -15,
            child: Opacity(
              opacity: 0.1,
              child: Icon(
                Icons.shopping_bag_rounded,
                size: 100 * widget.scaleFactor,
                color: Colors.white,
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(20 * widget.scaleFactor),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Summer Sale',
                  style: GoogleFonts.poppins(
                    fontSize: 18 * widget.scaleFactor,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 4 * widget.scaleFactor),
                Text(
                  'Up to 50% off',
                  style: GoogleFonts.poppins(
                    fontSize: 13 * widget.scaleFactor,
                    color: Colors.white.withOpacity(0.9),
                  ),
                ),
                SizedBox(height: 10 * widget.scaleFactor),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 14 * widget.scaleFactor,
                    vertical: 6 * widget.scaleFactor,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Text(
                    'Shop Now',
                    style: GoogleFonts.poppins(
                      fontSize: 11 * widget.scaleFactor,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF6A5AE0),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSection(String title, List<Product> products) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              title,
              style: GoogleFonts.poppins(
                fontSize: 16 * widget.scaleFactor,
                fontWeight: FontWeight.w700,
                color: const Color(0xFF1A1A1A),
              ),
            ),
            const Spacer(),
            Text(
              'See all',
              style: GoogleFonts.poppins(
                fontSize: 11 * widget.scaleFactor,
                fontWeight: FontWeight.w500,
                color: const Color(0xFF6A5AE0),
              ),
            ),
          ],
        ),
        SizedBox(height: 12 * widget.scaleFactor),

        // 🚀 This GridView only cares about products, not wishlist changes
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: products.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12 * widget.scaleFactor,
            mainAxisSpacing: 12 * widget.scaleFactor,
            childAspectRatio: 0.76,
          ),
          itemBuilder: (context, index) {
            return ProductCard(
              product: products[index],
              scaleFactor: widget.scaleFactor,
            );
          },
        ),
        SizedBox(height: 24 * widget.scaleFactor),
      ],
    );
  }

  int _generateRandomReviews() => Random().nextInt(200) + 30;
}
