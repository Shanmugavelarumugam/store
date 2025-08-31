import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:store/data/models/product_model.dart';
import 'package:store/bloc/cart/cart_bloc.dart';
import 'package:store/bloc/cart/cart_event.dart';
import 'package:store/bloc/auth/auth_bloc.dart';
import 'package:store/bloc/auth/auth_state.dart';
import 'package:store/presentation/screens/cart/cart_screen.dart';

class ProductActionBar extends StatelessWidget {
  final Product product;

  const ProductActionBar({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        // ✅ Get logged in user
        final user = state is LoginSuccess ? state.user : null;
        print(
          "🔍 ProductActionBar built for product: ${product.id}, user: ${user?.id ?? 'Guest'}",
        );

        return Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 10,
                offset: const Offset(0, -2),
              ),
            ],
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
          ),
          child: Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () {
                    if (user == null) {
                      print("⚠ Add to Cart failed: user not logged in");
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("⚠ Please log in first")),
                      );
                      return;
                    }

                    print(
                      "🛒 Adding product ${product.id} to cart for user ${user.id}",
                    );
                    // ✅ Correct usage of user.id
                    context.read<CartBloc>().add(
                      AddToCartEvent(user.id, product.id, 1),
                    );

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("✅ Added to cart")),
                    );
                  },
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    side: const BorderSide(color: Color(0xFF6A5AE0), width: 2),
                  ),
                  child: Text(
                    "Add to Cart",
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF6A5AE0),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    if (user == null) {
                      print("⚠ Buy Now failed: user not logged in");
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("⚠ Please log in first")),
                      );
                      return;
                    }

                    print(
                      "💳 Buy Now clicked → Navigating to CartScreen for user ${user.id}",
                    );
                    // ✅ Navigate to Cart/Checkout screen with logged-in userId
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => CartScreen(userId: user.id),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    backgroundColor: const Color(0xFF6A5AE0),
                  ),
                  child: Text(
                    "Buy Now",
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
