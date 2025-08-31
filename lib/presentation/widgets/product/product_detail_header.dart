import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:store/bloc/wishlist/wishlist_bloc.dart';
import 'package:store/bloc/wishlist/wishlist_event.dart';
import 'package:store/bloc/wishlist/wishlist_state.dart';
import 'package:store/data/models/product_model.dart';

class ProductDetailHeader extends StatelessWidget {
  final Product product;
  final int userId;

  const ProductDetailHeader({
    super.key,
    required this.product,
    required this.userId,
  });

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 380,
      pinned: true,
      backgroundColor: Colors.white,
      flexibleSpace: FlexibleSpaceBar(
        background: Hero(
          tag: 'product-${product.id}',
          child: Image.network(product.image, fit: BoxFit.cover),
        ),
      ),
      leading: _circleButton(
        icon: Icons.arrow_back_rounded,
        onTap: () => Navigator.pop(context),
      ),
      actions: [
        BlocBuilder<WishlistBloc, WishlistState>(
          builder: (context, state) {
            bool isInWishlist = false;

            if (state is WishlistLoaded) {
              isInWishlist = state.wishlist.any(
                (item) =>
                    item['product']['id'] == product.id ||
                    item['productId'] == product.id,
              );
            }

            return _circleButton(
              icon:
                  isInWishlist
                      ? Icons.favorite_rounded
                      : Icons.favorite_border_rounded,
              iconColor: isInWishlist ? Colors.red : Colors.grey[800],
              onTap: () {
                final bloc = context.read<WishlistBloc>();
                if (isInWishlist) {
                  bloc.add(RemoveWishlistItem(userId, product.id));
                } else {
                  bloc.add(AddWishlistItem(userId, product.id));
                }
              },
            );
          },
        ),
      ],
    );
  }

  Widget _circleButton({
    required IconData icon,
    required VoidCallback onTap,
    Color? iconColor,
  }) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        decoration: const BoxDecoration(
          color: Colors.white70,
          shape: BoxShape.circle,
        ),
        child: IconButton(icon: Icon(icon, color: iconColor), onPressed: onTap),
      ),
    );
  }
}
