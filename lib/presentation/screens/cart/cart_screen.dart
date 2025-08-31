// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';

// class CartScreen extends StatefulWidget {
//   final double scaleFactor;
//   const CartScreen({super.key, required this.scaleFactor});

//   @override
//   State<CartScreen> createState() => _CartScreenState();
// }

// class _CartScreenState extends State<CartScreen> {
//   List<Map<String, dynamic>> cartItems = List.generate(
//     5,
//     (index) => {
//       'name': 'Wireless Bluetooth Headphones ${index + 1}',
//       'price': 50.0 + index * 10,
//       'quantity': 1 + index,
//       'image':
//           'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=150&h=150&fit=crop',
//       'color':
//           [
//             const Color(0xFF6A5AE0),
//             const Color(0xFFFF8FA2),
//             const Color(0xFF5EC9A9),
//             const Color(0xFFFFB74D),
//             const Color(0xFF4FC3F7),
//           ][index],
//     },
//   );

//   double get totalPrice {
//     double total = 0;
//     for (var item in cartItems) {
//       total += (item['price'] as double) * (item['quantity'] as int);
//     }
//     return total;
//   }

//   void _buyNowSingleProduct(Map<String, dynamic> product) {
//     // Simulate single product purchase
//     showDialog(
//       context: context,
//       builder:
//           (context) => AlertDialog(
//             title: Text(
//               'Buy Now',
//               style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
//             ),
//             content: Text(
//               'Proceeding to checkout for ${product['name']}',
//               style: GoogleFonts.poppins(),
//             ),
//             actions: [
//               TextButton(
//                 onPressed: () => Navigator.pop(context),
//                 child: const Text('Cancel'),
//               ),
//               ElevatedButton(
//                 onPressed: () {
//                   Navigator.pop(context);
//                   // Navigate to checkout screen for single product
//                 },
//                 child: const Text('Confirm'),
//               ),
//             ],
//           ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     final scaleFactor = widget.scaleFactor;

//     return Scaffold(
//       backgroundColor: const Color(0xFFF8FAFF),
//       appBar: AppBar(
//         title: Text(
//           'My Cart',
//           style: GoogleFonts.poppins(
//             fontSize: 20 * scaleFactor,
//             fontWeight: FontWeight.w600,
//             color: const Color(0xFF1A1A1A),
//           ),
//         ),
//         centerTitle: true,
//         backgroundColor: Colors.white,
//         elevation: 0,
//         leading: IconButton(
//           icon: const Icon(
//             Icons.arrow_back_ios_rounded,
//             color: Color(0xFF6A5AE0),
//           ),
//           onPressed: () => Navigator.pop(context),
//         ),
//         actions: [
//           IconButton(
//             icon: const Icon(
//               Icons.delete_outline_rounded,
//               color: Color(0xFFFF6B6B),
//             ),
//             onPressed: () {
//               setState(() {
//                 cartItems.clear();
//               });
//             },
//           ),
//         ],
//       ),
//       body: Column(
//         children: [
//           // Cart items count
//           Container(
//             padding: EdgeInsets.symmetric(
//               horizontal: 20 * scaleFactor,
//               vertical: 12 * scaleFactor,
//             ),
//             color: Colors.white,
//             child: Row(
//               children: [
//                 Text(
//                   '${cartItems.length} Items',
//                   style: GoogleFonts.poppins(
//                     fontSize: 14 * scaleFactor,
//                     fontWeight: FontWeight.w600,
//                     color: const Color(0xFF666666),
//                   ),
//                 ),
//                 const Spacer(),
//                 Text(
//                   'Total: \$${totalPrice.toStringAsFixed(2)}',
//                   style: GoogleFonts.poppins(
//                     fontSize: 14 * scaleFactor,
//                     fontWeight: FontWeight.w600,
//                     color: const Color(0xFF6A5AE0),
//                   ),
//                 ),
//               ],
//             ),
//           ),

//           SizedBox(height: 8 * scaleFactor),

//           Expanded(
//             child: ListView.separated(
//               padding: EdgeInsets.all(16 * scaleFactor),
//               itemCount: cartItems.length,
//               separatorBuilder: (_, __) => SizedBox(height: 16 * scaleFactor),
//               itemBuilder: (context, index) {
//                 final item = cartItems[index];
//                 return _buildCartItem(item, index, scaleFactor);
//               },
//             ),
//           ),

//           // Total + Checkout in one row
//           Container(
//             padding: EdgeInsets.symmetric(
//               horizontal: 20 * scaleFactor,
//               vertical: 16 * scaleFactor,
//             ),
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.only(
//                 topLeft: Radius.circular(24 * scaleFactor),
//                 topRight: Radius.circular(24 * scaleFactor),
//               ),
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.black.withOpacity(0.1),
//                   blurRadius: 20,
//                   offset: const Offset(0, -5),
//                 ),
//               ],
//             ),
//             child: Row(
//               children: [
//                 // Total Price
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         'Total',
//                         style: GoogleFonts.poppins(
//                           fontSize: 16 * scaleFactor,
//                           fontWeight: FontWeight.w600,
//                           color: const Color(0xFF666666),
//                         ),
//                       ),
//                       Text(
//                         '\$${totalPrice.toStringAsFixed(2)}',
//                         style: GoogleFonts.poppins(
//                           fontSize: 20 * scaleFactor,
//                           fontWeight: FontWeight.w700,
//                           color: const Color(0xFF6A5AE0),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 SizedBox(width: 16 * scaleFactor),
//                 // Checkout Button
//                 SizedBox(
//                   height: 56 * scaleFactor,
//                   child: ElevatedButton(
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: const Color(0xFF6A5AE0),
//                       padding: EdgeInsets.symmetric(
//                         horizontal: 24 * scaleFactor,
//                       ),
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(16 * scaleFactor),
//                       ),
//                       elevation: 0,
//                     ),
//                     onPressed: () {},
//                     child: Text(
//                       'Checkout',
//                       style: GoogleFonts.poppins(
//                         fontSize: 16 * scaleFactor,
//                         fontWeight: FontWeight.w600,
//                         color: Colors.white,
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildCartItem(
//     Map<String, dynamic> item,
//     int index,
//     double scaleFactor,
//   ) {
//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(20 * scaleFactor),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.05),
//             blurRadius: 15,
//             offset: const Offset(0, 5),
//           ),
//         ],
//       ),
//       child: Padding(
//         padding: EdgeInsets.all(16 * scaleFactor),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // Product Row
//             Row(
//               children: [
//                 // Image
//                 Container(
//                   width: 80 * scaleFactor,
//                   height: 80 * scaleFactor,
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(12 * scaleFactor),
//                     color: item['color'] as Color,
//                     image: DecorationImage(
//                       image: NetworkImage(item['image'] as String),
//                       fit: BoxFit.cover,
//                     ),
//                   ),
//                 ),
//                 SizedBox(width: 16 * scaleFactor),
//                 // Product info
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         item['name'] as String,
//                         style: GoogleFonts.poppins(
//                           fontSize: 14 * scaleFactor,
//                           fontWeight: FontWeight.w600,
//                           color: const Color(0xFF1A1A1A),
//                         ),
//                         maxLines: 2,
//                         overflow: TextOverflow.ellipsis,
//                       ),
//                       SizedBox(height: 6 * scaleFactor),
//                       Text(
//                         '\$${(item['price'] as double).toStringAsFixed(2)}',
//                         style: GoogleFonts.poppins(
//                           fontSize: 16 * scaleFactor,
//                           fontWeight: FontWeight.w700,
//                           color: const Color(0xFF6A5AE0),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 // Delete icon
//                 GestureDetector(
//                   onTap: () {
//                     setState(() {
//                       cartItems.removeAt(index);
//                     });
//                   },
//                   child: Container(
//                     width: 36 * scaleFactor,
//                     height: 36 * scaleFactor,
//                     decoration: BoxDecoration(
//                       color: Colors.redAccent.withOpacity(0.1),
//                       shape: BoxShape.circle,
//                     ),
//                     child: Icon(
//                       Icons.delete,
//                       size: 20 * scaleFactor,
//                       color: Colors.redAccent,
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//             SizedBox(height: 12 * scaleFactor),

//             // Quantity + Buy/Save Later
//             Column(
//               children: [
//                 Row(
//                   children: [
//                     // Quantity controls
//                     Container(
//                       padding: EdgeInsets.symmetric(
//                         horizontal: 8 * scaleFactor,
//                         vertical: 4 * scaleFactor,
//                       ),
//                       decoration: BoxDecoration(
//                         color: const Color(0xFFF8F9FA),
//                         borderRadius: BorderRadius.circular(12 * scaleFactor),
//                       ),
//                       child: Row(
//                         children: [
//                           GestureDetector(
//                             onTap: () {
//                               setState(() {
//                                 if ((item['quantity'] as int) > 1) {
//                                   item['quantity'] =
//                                       (item['quantity'] as int) - 1;
//                                 }
//                               });
//                             },
//                             child: Container(
//                               width: 28 * scaleFactor,
//                               height: 28 * scaleFactor,
//                               decoration: BoxDecoration(
//                                 color: const Color(0xFFE9ECEF),
//                                 shape: BoxShape.circle,
//                               ),
//                               child: Icon(
//                                 Icons.remove,
//                                 size: 16 * scaleFactor,
//                                 color: const Color(0xFF666666),
//                               ),
//                             ),
//                           ),
//                           SizedBox(width: 8 * scaleFactor),
//                           Text(
//                             '${item['quantity'] as int}',
//                             style: GoogleFonts.poppins(
//                               fontSize: 14 * scaleFactor,
//                               fontWeight: FontWeight.w600,
//                             ),
//                           ),
//                           SizedBox(width: 8 * scaleFactor),
//                           GestureDetector(
//                             onTap: () {
//                               setState(() {
//                                 item['quantity'] =
//                                     (item['quantity'] as int) + 1;
//                               });
//                             },
//                             child: Container(
//                               width: 28 * scaleFactor,
//                               height: 28 * scaleFactor,
//                               decoration: BoxDecoration(
//                                 color: const Color(0xFF6A5AE0),
//                                 shape: BoxShape.circle,
//                               ),
//                               child: Icon(
//                                 Icons.add,
//                                 size: 16 * scaleFactor,
//                                 color: Colors.white,
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                     const Spacer(),
//                   ],
//                 ),
//                 SizedBox(height: 10 * scaleFactor),
//                 Row(
//                   children: [
//                     Expanded(
//                       child: ElevatedButton(
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: Colors.orange,
//                           padding: EdgeInsets.symmetric(
//                             vertical: 12 * scaleFactor,
//                           ),
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(
//                               10 * scaleFactor,
//                             ),
//                           ),
//                           elevation: 0,
//                         ),
//                         onPressed: () => _buyNowSingleProduct(item),
//                         child: Text(
//                           'Buy Now',
//                           style: GoogleFonts.poppins(
//                             fontSize: 14 * scaleFactor,
//                             fontWeight: FontWeight.w600,
//                             color: Colors.white,
//                           ),
//                         ),
//                       ),
//                     ),
//                     SizedBox(width: 12 * scaleFactor),
//                     Expanded(
//                       child: OutlinedButton.icon(
//                         style: OutlinedButton.styleFrom(
//                           backgroundColor: Colors.white,
//                           side: BorderSide(color: Colors.grey.shade300),
//                           padding: EdgeInsets.symmetric(
//                             vertical: 12 * scaleFactor,
//                           ),
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(
//                               10 * scaleFactor,
//                             ),
//                           ),
//                         ),
//                         onPressed: () {
//                           print("Saved ${item['name']} for later");
//                         },
//                         icon: Icon(
//                           Icons.favorite_border,
//                           size: 16 * scaleFactor,
//                           color: Colors.redAccent,
//                         ),
//                         label: Text(
//                           'Save Later',
//                           style: GoogleFonts.poppins(
//                             fontSize: 14 * scaleFactor,
//                             fontWeight: FontWeight.w500,
//                             color: Colors.redAccent,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:store/bloc/cart/cart_bloc.dart';
import 'package:store/bloc/cart/cart_event.dart';
import 'package:store/bloc/cart/cart_state.dart';
import 'package:store/bloc/wishlist/wishlist_bloc.dart';
import 'package:store/bloc/wishlist/wishlist_event.dart';
import 'package:store/bloc/wishlist/wishlist_state.dart';
import 'package:store/data/repositories/cart_repository.dart';

class CartScreen extends StatelessWidget {
  final int userId;
  final double scaleFactor;

  const CartScreen({Key? key, required this.userId, this.scaleFactor = 1.0})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => CartBloc(CartRepository())..add(LoadCart(userId)),
      child: Scaffold(
        backgroundColor: const Color(0xFFF8FAFF),
        appBar: AppBar(
          title: Text(
            'My Cart',
            style: GoogleFonts.poppins(
              fontSize: 20 * scaleFactor,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF1A1A1A),
            ),
          ),
          centerTitle: true,
          backgroundColor: Colors.white,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(
              Icons.arrow_back_ios_rounded,
              color: Color(0xFF6A5AE0),
            ),
            onPressed: () {
              Navigator.pushReplacementNamed(
                context,
                '/home',
              ); // or AppRoutes.home
            },
          ),
        ),
        body: BlocConsumer<CartBloc, CartState>(
          listener: (context, state) {
            if (state is CartError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message, style: GoogleFonts.poppins()),
                  backgroundColor: Colors.red,
                ),
              );
            }
          },
          builder: (context, state) {
            if (state is CartLoading) {
              return _buildLoadingState(scaleFactor);
            } else if (state is CartLoaded) {
              final cartItems = state.cartItems;
              final totalPrice = state.totalPrice;

              if (cartItems.isEmpty) {
                return _buildEmptyState(scaleFactor, context);
              }

              return _buildCartContent(
                context,
                cartItems,
                totalPrice,
                scaleFactor,
              );
            } else if (state is CartError) {
              return _buildErrorState(context, state.message, scaleFactor);
            }
            return const SizedBox();
          },
        ),
      ),
    );
  }

  Widget _buildLoadingState(double scaleFactor) {
    return ListView.builder(
      padding: EdgeInsets.all(16 * scaleFactor),
      itemCount: 3,
      itemBuilder: (context, index) {
        return Container(
          margin: EdgeInsets.only(bottom: 16 * scaleFactor),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20 * scaleFactor),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 15,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Padding(
            padding: EdgeInsets.all(16 * scaleFactor),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 80 * scaleFactor,
                      height: 80 * scaleFactor,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12 * scaleFactor),
                        color: const Color(0xFFE9ECEF),
                      ),
                    ),
                    SizedBox(width: 16 * scaleFactor),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: double.infinity,
                            height: 16 * scaleFactor,
                            color: const Color(0xFFE9ECEF),
                          ),
                          SizedBox(height: 8 * scaleFactor),
                          Container(
                            width: 80 * scaleFactor,
                            height: 20 * scaleFactor,
                            color: const Color(0xFFE9ECEF),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 12 * scaleFactor),
                Container(
                  width: 120 * scaleFactor,
                  height: 32 * scaleFactor,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE9ECEF),
                    borderRadius: BorderRadius.circular(12 * scaleFactor),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildEmptyState(double scaleFactor, BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.shopping_cart_outlined,
            size: 64 * scaleFactor,
            color: const Color(0xFF6A5AE0).withOpacity(0.5),
          ),
          SizedBox(height: 16 * scaleFactor),
          Text(
            'Your cart is empty',
            style: GoogleFonts.poppins(
              fontSize: 18 * scaleFactor,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF666666),
            ),
          ),
          SizedBox(height: 8 * scaleFactor),
          Text(
            'Start shopping to add items to your cart',
            style: GoogleFonts.poppins(
              fontSize: 14 * scaleFactor,
              color: const Color(0xFF999999),
            ),
          ),
          SizedBox(height: 24 * scaleFactor),
          ElevatedButton(
            onPressed: () {
              // Navigate to home screen
              Navigator.pushReplacementNamed(
                context,
                '/home',
              ); // or AppRoutes.home
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF6A5AE0),
              padding: EdgeInsets.symmetric(
                horizontal: 24 * scaleFactor,
                vertical: 12 * scaleFactor,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12 * scaleFactor),
              ),
            ),
            child: Text(
              'Continue Shopping',
              style: GoogleFonts.poppins(
                fontSize: 14 * scaleFactor,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorState(
    BuildContext context,
    String message,
    double scaleFactor,
  ) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(20 * scaleFactor),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline_rounded,
              size: 64 * scaleFactor,
              color: const Color(0xFFFF6B6B),
            ),
            SizedBox(height: 16 * scaleFactor),
            Text(
              'Oops! Something went wrong',
              style: GoogleFonts.poppins(
                fontSize: 18 * scaleFactor,
                fontWeight: FontWeight.w600,
                color: const Color(0xFF1A1A1A),
              ),
            ),
            SizedBox(height: 8 * scaleFactor),
            Text(
              message,
              style: GoogleFonts.poppins(
                fontSize: 14 * scaleFactor,
                color: const Color(0xFF666666),
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 24 * scaleFactor),
            ElevatedButton(
              onPressed: () {
                context.read<CartBloc>().add(LoadCart(userId));
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF6A5AE0),
                padding: EdgeInsets.symmetric(
                  horizontal: 24 * scaleFactor,
                  vertical: 12 * scaleFactor,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12 * scaleFactor),
                ),
              ),
              child: Text(
                'Try Again',
                style: GoogleFonts.poppins(
                  fontSize: 14 * scaleFactor,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCartContent(
    BuildContext context,
    List<dynamic> cartItems,
    double totalPrice,
    double scaleFactor,
  ) {
    return Column(
      children: [
        // Cart items count + Clear Cart
        Container(
          padding: EdgeInsets.symmetric(
            horizontal: 20 * scaleFactor,
            vertical: 12 * scaleFactor,
          ),
          color: Colors.white,
          child: Row(
            children: [
              Text(
                '${cartItems.length} Items',
                style: GoogleFonts.poppins(
                  fontSize: 14 * scaleFactor,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF666666),
                ),
              ),
              const Spacer(),
              if (cartItems.isNotEmpty)
                TextButton.icon(
                  onPressed: () {
                    context.read<CartBloc>().add(ClearCartEvent(userId));
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          'Cart cleared',
                          style: GoogleFonts.poppins(),
                        ),
                        backgroundColor: const Color(0xFF6A5AE0),
                      ),
                    );
                  },
                  icon: const Icon(
                    size: 22,
                    Icons.delete_forever,
                    color: Colors.redAccent,
                  ),
                  label: Text(
                    'Clear Cart',
                    style: GoogleFonts.poppins(
                      fontSize: 16 * scaleFactor,
                      fontWeight: FontWeight.w600,
                      color: Colors.redAccent,
                    ),
                  ),
                ),
            ],
          ),
        ),
        SizedBox(height: 8 * scaleFactor),

        // Cart items list
        Expanded(
          child: ListView.separated(
            padding: EdgeInsets.all(16 * scaleFactor),
            itemCount: cartItems.length,
            separatorBuilder: (_, __) => SizedBox(height: 16 * scaleFactor),
            itemBuilder: (context, index) {
              final item = cartItems[index];
              return _buildCartItem(context, item, index, scaleFactor);
            },
          ),
        ),

        // Total + Checkout bar
        Container(
          padding: EdgeInsets.symmetric(
            horizontal: 20 * scaleFactor,
            vertical: 16 * scaleFactor,
          ),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(24 * scaleFactor),
              topRight: Radius.circular(24 * scaleFactor),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 20,
                offset: const Offset(0, -5),
              ),
            ],
          ),
          child: Row(
            children: [
              // Total Price
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Total',
                      style: GoogleFonts.poppins(
                        fontSize: 16 * scaleFactor,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF666666),
                      ),
                    ),
                    Text(
                      '₹${totalPrice.toStringAsFixed(2)}',
                      style: GoogleFonts.poppins(
                        fontSize: 20 * scaleFactor,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF6A5AE0),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(width: 16 * scaleFactor),
              // Checkout Button
              SizedBox(
                height: 56 * scaleFactor,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF6A5AE0),
                    padding: EdgeInsets.symmetric(horizontal: 24 * scaleFactor),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16 * scaleFactor),
                    ),
                    elevation: 0,
                  ),
                  onPressed: () {
                    // Navigate to checkout screen
                  },
                  child: Text(
                    'Checkout',
                    style: GoogleFonts.poppins(
                      fontSize: 16 * scaleFactor,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildCartItem(
    BuildContext context,
    dynamic item,
    int index,
    double scaleFactor,
  ) {
    // Generate a color based on index (similar to your original code)
    final colors = [
      const Color(0xFF6A5AE0),
      const Color(0xFFFF8FA2),
      const Color(0xFF5EC9A9),
      const Color(0xFFFFB74D),
      const Color(0xFF4FC3F7),
    ];
    final itemColor = colors[index % colors.length];

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20 * scaleFactor),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.all(16 * scaleFactor),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Product row
            Row(
              children: [
                // Image
                Container(
                  width: 80 * scaleFactor,
                  height: 80 * scaleFactor,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12 * scaleFactor),
                    color: itemColor.withOpacity(0.2),
                    image:
                        item.product != null
                            ? DecorationImage(
                              image: NetworkImage(item.product!.image),
                              fit: BoxFit.cover,
                            )
                            : null,
                  ),
                  child:
                      item.product == null
                          ? Icon(
                            Icons.shopping_cart,
                            size: 32 * scaleFactor,
                            color: itemColor,
                          )
                          : null,
                ),
                SizedBox(width: 16 * scaleFactor),
                // Product info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.product?.name ?? 'Unknown Product',
                        style: GoogleFonts.poppins(
                          fontSize: 14 * scaleFactor,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF1A1A1A),
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(height: 6 * scaleFactor),
                      Text(
                        '₹${(item.product?.price ?? 0).toStringAsFixed(2)}',
                        style: GoogleFonts.poppins(
                          fontSize: 16 * scaleFactor,
                          fontWeight: FontWeight.w700,
                          color: const Color(0xFF6A5AE0),
                        ),
                      ),
                    ],
                  ),
                ),
                // Delete icon
                GestureDetector(
                  onTap:
                      () => context.read<CartBloc>().add(
                        RemoveCartEvent(item.id),
                      ),
                  child: Container(
                    width: 36 * scaleFactor,
                    height: 36 * scaleFactor,
                    decoration: BoxDecoration(
                      color: Colors.redAccent.withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.delete,
                      size: 22 * scaleFactor,
                      color: Colors.redAccent,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 12 * scaleFactor),

            // Quantity controls
            Row(
              children: [
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 8 * scaleFactor,
                    vertical: 4 * scaleFactor,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF8F9FA),
                    borderRadius: BorderRadius.circular(12 * scaleFactor),
                  ),
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: () {
                          if (item.quantity > 1) {
                            context.read<CartBloc>().add(
                              UpdateCartEvent(item.id, item.quantity - 1),
                            );
                          }
                        },
                        child: Container(
                          width: 28 * scaleFactor,
                          height: 28 * scaleFactor,
                          decoration: BoxDecoration(
                            color: const Color(0xFFE9ECEF),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.remove,
                            size: 16 * scaleFactor,
                            color: const Color(0xFF666666),
                          ),
                        ),
                      ),
                      SizedBox(width: 8 * scaleFactor),
                      Text(
                        '${item.quantity}',
                        style: GoogleFonts.poppins(
                          fontSize: 14 * scaleFactor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(width: 8 * scaleFactor),
                      GestureDetector(
                        onTap: () {
                          context.read<CartBloc>().add(
                            UpdateCartEvent(item.id, item.quantity + 1),
                          );
                        },
                        child: Container(
                          width: 28 * scaleFactor,
                          height: 28 * scaleFactor,
                          decoration: BoxDecoration(
                            color: const Color(0xFF6A5AE0),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.add,
                            size: 16 * scaleFactor,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const Spacer(),
              ],
            ),
            SizedBox(height: 10 * scaleFactor),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      padding: EdgeInsets.symmetric(vertical: 12 * scaleFactor),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10 * scaleFactor),
                      ),
                      elevation: 0,
                    ),
                    onPressed: () {
                      // Buy now functionality for single product
                      showDialog(
                        context: context,
                        builder:
                            (context) => AlertDialog(
                              title: Text(
                                'Buy Now',
                                style: GoogleFonts.poppins(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              content: Text(
                                'Proceeding to checkout for ${item.product?.name ?? 'this product'}',
                                style: GoogleFonts.poppins(),
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () => Navigator.pop(context),
                                  child: const Text('Cancel'),
                                ),
                                ElevatedButton(
                                  onPressed: () {
                                    Navigator.pop(context);
                                    // Navigate to checkout screen for single product
                                  },
                                  child: const Text('Confirm'),
                                ),
                              ],
                            ),
                      );
                    },
                    child: Text(
                      'Buy Now',
                      style: GoogleFonts.poppins(
                        fontSize: 14 * scaleFactor,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 12 * scaleFactor),
                Expanded(
                  child: BlocBuilder<WishlistBloc, WishlistState>(
                    builder: (context, state) {
                      bool isInWishlist = false;

                      if (state is WishlistLoaded) {
                        isInWishlist = state.wishlist.any(
                          (w) => w['productId'] == item.product?.id,
                        );
                      }

                      return OutlinedButton.icon(
                        style: OutlinedButton.styleFrom(
                          backgroundColor: Colors.white,
                          side: BorderSide(
                            color:
                                isInWishlist
                                    ? Colors.redAccent
                                    : Colors.grey.shade300,
                          ),
                          padding: EdgeInsets.symmetric(
                            vertical: 12 * scaleFactor,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                              10 * scaleFactor,
                            ),
                          ),
                        ),
                        onPressed: () {
                          if (item.product != null) {
                            if (!isInWishlist) {
                              // Add to wishlist
                              context.read<WishlistBloc>().add(
                                AddWishlistItem(userId, item.product!.id),
                              );
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    'Saved ${item.product?.name ?? 'item'} for later',
                                    style: GoogleFonts.poppins(),
                                  ),
                                  backgroundColor: const Color(0xFF6A5AE0),
                                ),
                              );
                            } else {
                              // Remove from wishlist
                              context.read<WishlistBloc>().add(
                                RemoveWishlistItem(userId, item.product!.id),
                              );
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    'Removed ${item.product?.name ?? 'item'} from wishlist',
                                    style: GoogleFonts.poppins(),
                                  ),
                                  backgroundColor: Colors.redAccent,
                                ),
                              );
                            }
                          }
                        },
                        icon: Icon(
                          isInWishlist ? Icons.favorite : Icons.favorite_border,
                          size: 16 * scaleFactor,
                          color:
                              isInWishlist
                                  ? Colors.redAccent
                                  : Colors.redAccent,
                        ),
                        label: Text(
                          isInWishlist ? 'Saved' : 'Save Later',
                          style: GoogleFonts.poppins(
                            fontSize: 14 * scaleFactor,
                            fontWeight: FontWeight.w500,
                            color:
                                isInWishlist
                                    ? Colors.redAccent
                                    : Colors.redAccent,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
