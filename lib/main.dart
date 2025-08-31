import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:store/bloc/auth/auth_bloc.dart';
import 'package:store/bloc/cart/cart_bloc.dart';
import 'package:store/bloc/product/product_event.dart';
import 'package:store/bloc/wishlist/wishlist_bloc.dart';
import 'package:store/bloc/product/product_bloc.dart'; // 👈 import
import 'package:store/data/repositories/auth_repository.dart';
import 'package:store/data/repositories/cart_repository.dart';
import 'package:store/data/repositories/wishlist_repository.dart';
import 'package:store/data/repositories/product_repository.dart'; // 👈 import
import 'app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => AuthBloc(repository: AuthRepository())),
        BlocProvider(create: (_) => CartBloc(CartRepository())),
        BlocProvider(create: (_) => WishlistBloc(WishlistRepository())),

        // 👇 Provide ProductBloc globally so it's not disposed
        BlocProvider(
          create: (_) => ProductBloc(ProductRepository())..add(LoadProducts()),
        ),
      ],
      child: const MyEcommerceApp(),
    ),
  );
}
