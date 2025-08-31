import 'package:equatable/equatable.dart';

abstract class ProductEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadProducts extends ProductEvent {}

class LoadTopViewed extends ProductEvent {}

class LoadTopSelling extends ProductEvent {}

class LoadProductById extends ProductEvent {
  final int productId;
  LoadProductById(this.productId);

  @override
  List<Object?> get props => [productId];
}
