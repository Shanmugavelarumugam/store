import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:store/bloc/product/product_bloc.dart';
import 'package:store/bloc/product/product_event.dart';
import 'package:store/bloc/product/product_state.dart';
import 'package:store/bloc/wishlist/wishlist_bloc.dart';
import 'package:store/data/models/product_model.dart';
import 'package:store/presentation/widgets/product/product_action_bar.dart';
import 'package:store/presentation/widgets/product/product_detail_header.dart';
import 'package:store/presentation/widgets/product/product_detail_reviews.dart';
import 'package:store/presentation/widgets/product/product_detail_sections.dart';
import 'package:store/presentation/widgets/product/product_detail_similar.dart';
import 'package:shimmer/shimmer.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProductDetailScreen extends StatelessWidget {
  final int productId;

  const ProductDetailScreen({super.key, required this.productId});

  Future<int> _getUserId() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt('user_id') ?? 0;
  }

  @override
  Widget build(BuildContext context) {
    context.read<ProductBloc>().add(LoadProductById(productId));

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD),
      body: BlocBuilder<ProductBloc, ProductState>(
        builder: (context, state) {
          if (state is ProductDetailLoading) {
            return _buildLoadingShimmer();
          } else if (state is ProductDetailLoaded) {
            final product = state.product;
            final similar = state.similar;

            return FutureBuilder<int>(
              future: _getUserId(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }
                final userId = snapshot.data!;
                return Stack(
                  children: [
                    CustomScrollView(
                      slivers: [
                        ProductDetailHeader(product: product, userId: userId),
                        ProductDetailSections(product: product),
                        ProductDetailSimilar(similarProducts: similar),
                        ProductDetailReviews(productId: product.id),
                        const SliverToBoxAdapter(child: SizedBox(height: 120)),
                      ],
                    ),
                    Positioned(
                      left: 0,
                      right: 0,
                      bottom: 0,
                      child: SafeArea(
                        top: false,
                        child: ProductActionBar(product: product),
                      ),
                    ),
                  ],
                );
              },
            );
          } else if (state is ProductLoaded) {
            return const Center(
              child: Text(
                "Select a product to view details",
                style: TextStyle(color: Colors.grey),
              ),
            );
          } else if (state is ProductError) {
            return _buildErrorState(context, state.message);
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }

  Widget _buildErrorState(BuildContext context, String message) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.error_outline_rounded,
            size: 64,
            color: Color(0xFFFF6B6B),
          ),
          const SizedBox(height: 16),
          Text(
            "Oops! Something went wrong",
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            message,
            style: GoogleFonts.poppins(
              fontSize: 14,
              color: const Color(0xFF666666),
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () {
              context.read<ProductBloc>().add(LoadProductById(productId));
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF6A5AE0),
            ),
            child: const Text("Try Again"),
          ),
        ],
      ),
    );
  }
}

Widget _buildLoadingShimmer() {
  return CustomScrollView(
    slivers: [
      SliverToBoxAdapter(
        child: Shimmer.fromColors(
          baseColor: Colors.grey.shade300,
          highlightColor: Colors.grey.shade100,
          child: Container(height: 300, color: Colors.white),
        ),
      ),
      SliverList(
        delegate: SliverChildBuilderDelegate(
          (_, __) => Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Shimmer.fromColors(
              baseColor: Colors.grey.shade300,
              highlightColor: Colors.grey.shade100,
              child: Container(height: 20, color: Colors.white),
            ),
          ),
          childCount: 10,
        ),
      ),
    ],
  );
}
