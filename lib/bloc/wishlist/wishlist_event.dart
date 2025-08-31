import 'package:equatable/equatable.dart';

abstract class WishlistEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadWishlist extends WishlistEvent {
  final int userId;
  LoadWishlist(this.userId);
}

class AddWishlistItem extends WishlistEvent {
  final int userId;
  final int productId;
  AddWishlistItem(this.userId, this.productId);
}

class RemoveWishlistItem extends WishlistEvent {
  final int userId;
  final int productId;
  RemoveWishlistItem(this.userId, this.productId);
}

class ClearWishlist extends WishlistEvent {
  final int userId;
  ClearWishlist(this.userId);
}
