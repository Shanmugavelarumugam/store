import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:store/bloc/cart/cart_bloc.dart';
import 'package:store/bloc/cart/cart_event.dart';
import 'package:store/data/models/cart_model.dart';
import 'package:store/data/models/product_model.dart';

class DeliveryInfo extends StatelessWidget {
  const DeliveryInfo({super.key});

  @override
  Widget build(BuildContext context) {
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
            "Delivery Information",
            style: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 12),
          _item(
            Icons.local_shipping,
            "Free Shipping",
            "Free delivery for orders above \$50",
          ),
          _item(
            Icons.assignment_return,
            "Easy Returns",
            "30 days return policy",
          ),
          _item(
            Icons.security,
            "Secure Payment",
            "100% secure payment processing",
          ),
        ],
      ),
    );
  }

  Widget _item(IconData icon, String title, String subtitle) => ListTile(
    leading: Icon(icon, color: const Color(0xFF6A5AE0)),
    title: Text(title, style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
    subtitle: Text(subtitle, style: GoogleFonts.poppins(fontSize: 12)),
  );
}


// class ProductActionBar extends StatelessWidget {
//   final int userId;
//   final Product product;

//   const ProductActionBar({
//     super.key,
//     required this.userId,
//     required this.product,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.all(20),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.1),
//             blurRadius: 10,
//             offset: const Offset(0, -2),
//           ),
//         ],
//         borderRadius: const BorderRadius.only(
//           topLeft: Radius.circular(20),
//           topRight: Radius.circular(20),
//         ),
//       ),
//       child: Row(
//         children: [
//           Expanded(
//             child: OutlinedButton(
//               onPressed: () {
//                 context.read<CartBloc>().add(
//                   AddToCartEvent(userId, product.id, 1),
//                 );
//                 ScaffoldMessenger.of(
//                   context,
//                 ).showSnackBar(const SnackBar(content: Text("Added to cart")));
//               },
//               style: OutlinedButton.styleFrom(
//                 padding: const EdgeInsets.symmetric(vertical: 16),
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 side: const BorderSide(color: Color(0xFF6A5AE0), width: 2),
//               ),
//               child: Text(
//                 "Add to Cart",
//                 style: GoogleFonts.poppins(
//                   fontSize: 16,
//                   fontWeight: FontWeight.w600,
//                   color: const Color(0xFF6A5AE0),
//                 ),
//               ),
//             ),
//           ),
//           const SizedBox(width: 16),
//           Expanded(
//             child: ElevatedButton(
//               onPressed: () {
//                 debugPrint("💳 Buy Now clicked");
//               },
//               style: ElevatedButton.styleFrom(
//                 padding: const EdgeInsets.symmetric(vertical: 16),
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 backgroundColor: const Color(0xFF6A5AE0),
//               ),
//               child: Text(
//                 "Buy Now",
//                 style: GoogleFonts.poppins(
//                   fontSize: 16,
//                   fontWeight: FontWeight.w600,
//                   color: Colors.white,
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
