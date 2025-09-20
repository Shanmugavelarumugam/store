import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:store/bloc/auth/auth_bloc.dart';
import 'package:store/bloc/cart/cart_bloc.dart';
import 'package:store/bloc/product/product_bloc.dart';
import 'package:store/bloc/product/product_event.dart';
import 'package:store/bloc/wishlist/wishlist_bloc.dart';
import 'package:store/data/repositories/auth_repository.dart';
import 'package:store/data/repositories/cart_repository.dart';
import 'package:store/data/repositories/product_repository.dart';
import 'package:store/data/repositories/wishlist_repository.dart';
import 'app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Create repositories once so they can be reused across blocs if needed
  final authRepository = AuthRepository();
  final cartRepository = CartRepository();
  final wishlistRepository = WishlistRepository();
  final productRepository = ProductRepository();

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider<AuthBloc>(
          create: (_) => AuthBloc(repository: authRepository),
        ),
        BlocProvider<CartBloc>(create: (_) => CartBloc(cartRepository)),
        BlocProvider<WishlistBloc>(
          create: (_) => WishlistBloc(wishlistRepository),
        ),
        BlocProvider<ProductBloc>(
          create:
              (_) =>
                  ProductBloc(productRepository)
                    ..add(LoadProducts()), // load products immediately
        ),
      ],
      child: const MyEcommerceApp(),
    ),
  );
}
