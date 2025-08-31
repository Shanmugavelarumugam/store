import 'package:equatable/equatable.dart';

abstract class CartEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadCart extends CartEvent {
  final int userId;
  LoadCart(this.userId);

  @override
  List<Object?> get props => [userId];
}

class AddToCartEvent extends CartEvent {
  final int userId;
  final int productId;
  final int quantity;

  AddToCartEvent(this.userId, this.productId, this.quantity);

  @override
  List<Object?> get props => [userId, productId, quantity];
}

class UpdateCartEvent extends CartEvent {
  final int cartId;
  final int quantity;

  UpdateCartEvent(this.cartId, this.quantity);

  @override
  List<Object?> get props => [cartId, quantity];
}

class RemoveCartEvent extends CartEvent {
  final int cartId;

  RemoveCartEvent(this.cartId);

  @override
  List<Object?> get props => [cartId];
}

class ClearCartEvent extends CartEvent {
  final int userId;

  ClearCartEvent(this.userId);

  @override
  List<Object?> get props => [userId];
}
