import 'package:equatable/equatable.dart';
import 'package:store/data/models/product_model.dart';

abstract class ProductState extends Equatable {
  @override
  List<Object?> get props => [];
}

class ProductInitial extends ProductState {}

class ProductLoading extends ProductState {}

class ProductLoaded extends ProductState {
  final List<Product> products;
  ProductLoaded(this.products);

  @override
  List<Object?> get props => [products];
}

class ProductError extends ProductState {
  final String message;
  ProductError(this.message);

  @override
  List<Object?> get props => [message];
}

class ProductDetailLoading extends ProductState {}

class ProductDetailLoaded extends ProductState {
  final Product product;
  final List<Product> similar;
  final List<Product> allProducts; // 👈 keep cached list

  ProductDetailLoaded({
    required this.product,
    required this.similar,
    required this.allProducts,
  });

  @override
  List<Object?> get props => [product, similar, allProducts];
}
