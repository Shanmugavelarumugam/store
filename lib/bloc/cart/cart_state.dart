import 'package:equatable/equatable.dart';
import 'package:store/data/models/cart_model.dart';

abstract class CartState extends Equatable {
  @override
  List<Object?> get props => [];
}

class CartInitial extends CartState {}

class CartLoading extends CartState {}

class CartLoaded extends CartState {
  final List<CartModel> cartItems;
  CartLoaded(this.cartItems);

  double get totalPrice => cartItems.fold(0, (sum, item) => sum + item.price);

  @override
  List<Object?> get props => [cartItems];
}

class CartError extends CartState {
  final String message;
  CartError(this.message);

  @override
  List<Object?> get props => [message];
}
