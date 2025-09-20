import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:store/bloc/auth/auth_bloc.dart';
import 'package:store/bloc/auth/auth_state.dart';
import 'package:store/bloc/cart/cart_bloc.dart';
import 'package:store/bloc/cart/cart_event.dart';
import 'package:store/bloc/wishlist/wishlist_bloc.dart';
import 'package:store/bloc/wishlist/wishlist_event.dart';
import 'package:store/bloc/wishlist/wishlist_state.dart';
import 'package:store/data/repositories/wishlist_repository.dart';
import 'package:store/routes/app_routes.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iconsax/iconsax.dart';
import 'package:shimmer/shimmer.dart';

class WishlistScreen extends StatefulWidget {
  const WishlistScreen({super.key});

  @override
  State<WishlistScreen> createState() => _WishlistScreenState();
}

class _WishlistScreenState extends State<WishlistScreen> {
  int? _userId;
  String? _lastAction;

  @override
  void initState() {
    super.initState();
    _loadUserId();
  }

  Future<void> _loadUserId() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() => _userId = prefs.getInt('user_id'));
  }

  @override
  Widget build(BuildContext context) {
    if (_userId == null) return const _LoadingIndicator();

    return BlocProvider(
      create:
          (_) =>
              WishlistBloc(WishlistRepository())..add(LoadWishlist(_userId!)),
      child: Scaffold(
        backgroundColor: const Color(0xFFF8F9FA),
        appBar: _buildAppBar(),
        body: BlocConsumer<WishlistBloc, WishlistState>(
          listener: (context, state) {
            if (state is WishlistLoaded && _lastAction != null) {
              String message = "Wishlist updated successfully";
              if (_lastAction == 'remove') {
                message = "Item removed from wishlist";
              } else if (_lastAction == 'clear') {
                message = "Wishlist cleared successfully";
              } else if (_lastAction == 'add_to_cart') {
                message = "Item added to cart";
              }
              _showSnackBar(context, message, true);
              _lastAction = null;
            } else if (state is WishlistError) {
              _showSnackBar(context, state.message, false);
              _lastAction = null;
            }
          },
          buildWhen: (previous, current) => true,
          builder: (context, state) {
            if (state is WishlistLoading) return _buildLoadingState();
            if (state is WishlistError) return _buildErrorState(state.message);
            if (state is WishlistLoaded) {
              return state.wishlist.isEmpty
                  ? _buildEmptyState()
                  : _buildWishlistItems(state.wishlist);
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }

  AppBar _buildAppBar() => AppBar(
    automaticallyImplyLeading: false,
    backgroundColor: Colors.white,
    elevation: 0,
    title: Row(
      children: [
        Container(
          height: 40,
          width: 40,
          decoration: BoxDecoration(
            color: const Color(0xFF6A5AE0).withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: IconButton(
            icon: const Icon(
              Iconsax.arrow_left_2,
              size: 20,
              color: Color(0xFF6A5AE0),
            ),
            onPressed:
                () => Navigator.pushReplacementNamed(context, AppRoutes.home),
          ),
        ),
        const SizedBox(width: 16),
        Text(
          "My Wishlist",
          style: GoogleFonts.poppins(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: const Color(0xFF1A1A1A),
          ),
        ),
      ],
    ),
    actions: [
      BlocBuilder<WishlistBloc, WishlistState>(
        builder: (context, state) {
          final hasItems = state is WishlistLoaded && state.wishlist.isNotEmpty;
          return Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Container(
              height: 40,
              width: 40,
              decoration: BoxDecoration(
                color:
                    hasItems
                        ? const Color(0xFFFF6B6B).withOpacity(0.1)
                        : Colors.grey.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: IconButton(
                icon: Icon(
                  Iconsax.trash,
                  color: hasItems ? const Color(0xFFFF6B6B) : Colors.grey[400],
                  size: 20,
                ),
                onPressed:
                    hasItems
                        ? () => _showClearConfirmationDialog(context)
                        : null,
              ),
            ),
          );
        },
      ),
    ],
  );

  Widget _buildLoadingState() => GridView.builder(
    padding: const EdgeInsets.all(20),
    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: 2,
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      childAspectRatio: 0.7,
    ),
    itemCount: 4,
    itemBuilder:
        (_, __) => Shimmer.fromColors(
          baseColor: Colors.grey.shade300,
          highlightColor: Colors.grey.shade100,
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
          ),
        ),
  );

  Widget _buildEmptyState() => _buildStatePlaceholder(
    icon: Iconsax.heart,
    color: const Color(0xFF6A5AE0).withOpacity(0.1),
    title: "Your wishlist is empty",
    subtitle: "Start adding items you love to see them here!",
    buttonText: "Browse Products",
    onPressed: () => Navigator.pushReplacementNamed(context, AppRoutes.home),
  );

  Widget _buildErrorState(String message) => _buildStatePlaceholder(
    icon: Iconsax.warning_2,
    color: Colors.red.withOpacity(0.1),
    title: "Something went wrong",
    subtitle: message,
    buttonText: "Try Again",
    onPressed: () => context.read<WishlistBloc>().add(LoadWishlist(_userId!)),
  );

  Widget _buildStatePlaceholder({
    required IconData icon,
    required Color color,
    required String title,
    required String subtitle,
    required String buttonText,
    required VoidCallback onPressed,
  }) => Center(
    child: Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
            child: Icon(icon, size: 60, color: const Color(0xFF6A5AE0)),
          ),
          const SizedBox(height: 24),
          Text(
            title,
            style: GoogleFonts.poppins(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF1A1A1A),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              fontSize: 14,
              color: const Color(0xFF666666),
            ),
          ),
          const SizedBox(height: 32),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: onPressed,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF6A5AE0),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                elevation: 0,
              ),
              child: Text(
                buttonText,
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    ),
  );

  Widget _buildWishlistItems(List<dynamic> wishlist) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            children: [
              Text(
                "Your Wishlist",
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFF6A5AE0).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  "${wishlist.length} ${wishlist.length == 1 ? 'item' : 'items'}",
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF6A5AE0),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Expanded(
          child: GridView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 30,
              mainAxisSpacing: 16,
              childAspectRatio:
                  MediaQuery.of(context).size.width > 400 ? 0.72 : 0.7,
            ),
            itemCount: wishlist.length,
            itemBuilder: (_, index) {
              final item = wishlist[index]["product"];
              final productId = item["id"];
              return _wishlistItem(item, productId);
            },
          ),
        ),
      ],
    );
  }

  Widget _wishlistItem(Map<String, dynamic> item, int productId) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 15,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Product Image
              Container(
                height: 140,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                  ),
                  image: DecorationImage(
                    image: NetworkImage(item["image"]),
                    fit: BoxFit.cover,
                  ),
                ),
              ),

              // Product Details
              Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item["name"],
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        height: 1.3,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "₹${item["price"].toStringAsFixed(2)}",
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF6A5AE0),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(Iconsax.star1, size: 14, color: Colors.amber[400]),
                        const SizedBox(width: 4),
                        Text(
                          "4.5 (128)",
                          style: GoogleFonts.poppins(
                            fontSize: 11,
                            color: const Color(0xFF666666),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),

          // Action Buttons
          Positioned(
            top: 8,
            right: 8,
            child: Column(
              children: [
                // Remove from wishlist button
                Container(
                  width: 32,
                  height: 32,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 8,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                  child: IconButton(
                    icon: Icon(
                      Iconsax.heart_remove,
                      size: 16,
                      color: Colors.red[400],
                    ),
                    onPressed: () {
                      _lastAction = 'remove';
                      context.read<WishlistBloc>().add(
                        RemoveWishlistItem(_userId!, productId),
                      );
                    },
                    padding: EdgeInsets.zero,
                  ),
                ),
                const SizedBox(height: 8),
                // Add to cart button
                // Add inside Positioned > Column > Add to cart button
                Container(
                  width: 32,
                  height: 32,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 8,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                  child: BlocBuilder<AuthBloc, AuthState>(
                    builder: (context, state) {
                      final user = state is LoginSuccess ? state.user : null;
                      return IconButton(
                        icon: Icon(
                          Iconsax.shopping_cart,
                          size: 16,
                          color: const Color(0xFF6A5AE0),
                        ),
                        onPressed: () {
                          if (user == null) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("⚠ Please log in first"),
                              ),
                            );
                            return;
                          }

                          _lastAction = 'add_to_cart';
                          context.read<CartBloc>().add(
                            AddToCartEvent(user.id, productId, 1),
                          );

                          _showSnackBar(context, "✅ Added to cart", true);
                        },
                        padding: EdgeInsets.zero,
                      );
                    },
                  ),
                ),

              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showClearConfirmationDialog(BuildContext context) {
    showDialog(
      context: context,
      builder:
          (_) => Dialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      color: const Color(0xFFFF6B6B).withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Iconsax.trash,
                      size: 30,
                      color: const Color(0xFFFF6B6B),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    "Clear Wishlist?",
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "Are you sure you want to remove all items from your wishlist?",
                    textAlign: TextAlign.center,
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: const Color(0xFF666666),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => Navigator.pop(context),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            side: BorderSide(color: Colors.grey.shade300),
                          ),
                          child: Text(
                            "Cancel",
                            style: GoogleFonts.poppins(
                              color: const Color(0xFF666666),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.pop(context);
                            _lastAction = 'clear';
                            context.read<WishlistBloc>().add(
                              ClearWishlist(_userId!),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFFF6B6B),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            elevation: 0,
                          ),
                          child: Text(
                            "Clear All",
                            style: GoogleFonts.poppins(
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
    );
  }

  void _showSnackBar(BuildContext context, String message, bool isSuccess) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message, style: GoogleFonts.poppins(color: Colors.white)),
        backgroundColor: isSuccess ? const Color(0xFF4CAF50) : Colors.red,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        duration: const Duration(seconds: 2),
        margin: const EdgeInsets.all(16),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      ),
    );
  }
}

class _LoadingIndicator extends StatelessWidget {
  const _LoadingIndicator();

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: const Color(0xFFF8F9FA),
    body: Center(
      child: Container(
        width: 60,
        height: 60,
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
        child: const CircularProgressIndicator(
          valueColor: AlwaysStoppedAnimation(Color(0xFF6A5AE0)),
        ),
      ),
    ),
  );
}
