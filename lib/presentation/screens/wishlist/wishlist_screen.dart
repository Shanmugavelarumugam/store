import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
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
  String? _lastAction; // Track the last action performed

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
            // Only show success message for specific actions, not every reload
            if (state is WishlistLoaded && _lastAction != null) {
              String message = "Wishlist updated successfully";
              if (_lastAction == 'remove') {
                message = "Item removed from wishlist";
              } else if (_lastAction == 'clear') {
                message = "Wishlist cleared successfully";
              }
              _showSnackBar(context, message, true);
              _lastAction = null; // Reset action
            } else if (state is WishlistError) {
              _showSnackBar(context, state.message, false);
              _lastAction = null;
            }
          },
          buildWhen: (previous, current) {
            // Always rebuild when state changes
            return true;
          },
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
    title: _appBarTitle("My Wishlist"),
    backgroundColor: Colors.white,
    elevation: 0,
    centerTitle: true,
    iconTheme: const IconThemeData(color: Color(0xFF6A5AE0)),
    leading: IconButton(
      icon: const Icon(
        Iconsax.arrow_left_2,
        size: 24,
        color: Color(0xFF6A5AE0),
      ),
      onPressed: () => Navigator.pushReplacementNamed(context, AppRoutes.home),
    ),
    actions: [
      BlocBuilder<WishlistBloc, WishlistState>(
        builder: (context, state) {
          final hasItems = state is WishlistLoaded && state.wishlist.isNotEmpty;
          return IconButton(
            icon: Icon(
              Iconsax.trash,
              color: hasItems ? const Color(0xFFFF6B6B) : Colors.grey[400],
              size: 24,
            ),
            onPressed:
                hasItems ? () => _showClearConfirmationDialog(context) : null,
          );
        },
      ),
    ],
  );

  Text _appBarTitle(String text) => Text(
    text,
    style: GoogleFonts.poppins(
      fontSize: 20,
      fontWeight: FontWeight.w600,
      color: const Color(0xFF1A1A1A),
    ),
  );

  Widget _buildLoadingState() => ListView.builder(
    padding: const EdgeInsets.all(20),
    itemCount: 4,
    itemBuilder:
        (_, __) => Shimmer.fromColors(
          baseColor: Colors.grey.shade300,
          highlightColor: Colors.grey.shade100,
          child: _shimmerItem(),
        ),
  );

  Widget _shimmerItem() => Container(
    margin: const EdgeInsets.only(bottom: 16),
    height: 140,
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.05),
          blurRadius: 10,
          offset: const Offset(0, 4),
        ),
      ],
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
          _buildCircleIcon(icon, color, 120),
          const SizedBox(height: 24),
          Text(
            title,
            style: GoogleFonts.poppins(
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            subtitle,
            style: GoogleFonts.poppins(
              fontSize: 14,
              color: const Color(0xFF666666),
            ),
          ),
          const SizedBox(height: 32),
          _primaryButton(buttonText, onPressed),
        ],
      ),
    ),
  );

  Widget _buildWishlistItems(List<dynamic> wishlist) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
      itemCount: wishlist.length + 1, // +1 for header
      itemBuilder: (_, index) {
        if (index == 0) return _wishlistHeader(wishlist.length);
        final item = wishlist[index - 1]["product"];
        final productId = item["id"];
        return _wishlistItem(item, productId); // pass productId for ValueKey
      },
    );
  }

  Widget _wishlistHeader(int count) => Column(
    children: [
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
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
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 6),
              decoration: BoxDecoration(
                color: const Color(0xFF6A5AE0).withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                "$count ${count == 1 ? 'item' : 'items'}",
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
      const SizedBox(height: 16), // <-- Added spacing here
    ],
  );

  Widget _wishlistItem(Map<String, dynamic> item, int productId) {
    return AnimatedContainer(
      key: ValueKey(productId), // ensures Flutter detects change
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.only(bottom: 16),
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
          Row(children: [_productImage(item["image"]), _productDetails(item)]),
          Positioned(
            top: 40,
            right: 8,
            child: _iconButton(Iconsax.heart_remove, Colors.red[400]!, () {
              _lastAction = 'remove';
              context.read<WishlistBloc>().add(
                RemoveWishlistItem(_userId!, productId),
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _productImage(String imageUrl) => Container(
    width: 120,
    height: 120,
    decoration: BoxDecoration(
      borderRadius: const BorderRadius.only(
        topLeft: Radius.circular(20),
        bottomLeft: Radius.circular(20),
      ),
      image: DecorationImage(image: NetworkImage(imageUrl), fit: BoxFit.cover),
    ),
  );

  Widget _productDetails(Map<String, dynamic> item) => Expanded(
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            item["name"],
            style: GoogleFonts.poppins(
              fontSize: 15,
              fontWeight: FontWeight.w600,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 8),
          Text(
            "₹${item["price"].toStringAsFixed(2)}",
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: const Color(0xFF6A5AE0),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Icon(Iconsax.star1, size: 16, color: Colors.amber[400]),
              const SizedBox(width: 4),
              Text(
                "4.5 (128 reviews)",
                style: GoogleFonts.poppins(
                  fontSize: 12,
                  color: const Color(0xFF666666),
                ),
              ),
            ],
          ),
        ],
      ),
    ),
  );

  Widget _iconButton(IconData icon, Color color, VoidCallback onPressed) =>
      Container(
        width: 36,
        height: 36,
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
          icon: Icon(icon, color: color, size: 20),
          onPressed: onPressed,
        ),
      );

  Widget _buildCircleIcon(IconData icon, Color color, double size) => Container(
    width: size,
    height: size,
    decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    child: Icon(icon, size: size / 2, color: color.withOpacity(0.7)),
  );

  Widget _primaryButton(String text, VoidCallback onPressed) => ElevatedButton(
    onPressed: onPressed,
    style: ElevatedButton.styleFrom(
      backgroundColor: const Color(0xFF6A5AE0),
      foregroundColor: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 2,
    ),
    child: Text(
      text,
      style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600),
    ),
  );

  void _showClearConfirmationDialog(BuildContext context) {
    showDialog(
      context: context,
      builder:
          (_) => AlertDialog(
            title: const Text("Clear Wishlist?"),
            content: const Text(
              "Are you sure you want to remove all items from your wishlist?",
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("Cancel"),
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  _lastAction = 'clear'; // Set action before triggering
                  context.read<WishlistBloc>().add(ClearWishlist(_userId!));
                },
                child: const Text("Clear All"),
              ),
            ],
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
      ),
    );
  }
}

class _LoadingIndicator extends StatelessWidget {
  const _LoadingIndicator();
  @override
  Widget build(BuildContext context) =>
      const Center(child: CircularProgressIndicator());
}
