// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'product_event.dart';
// import 'product_state.dart';
// import 'package:store/data/repositories/product_repository.dart';
// import 'package:store/data/models/product_model.dart';

// class ProductDetailBloc extends Bloc<ProductEvent, ProductState> {
//   final ProductRepository repository;

//   ProductDetailBloc(this.repository) : super(ProductInitial()) {
//     on<LoadProductById>((event, emit) async {
//       emit(ProductDetailLoading());
//       try {
//         final product = await repository.fetchProductById(event.productId);
//         final similar = await repository.fetchSimilarProducts(event.productId);
//         emit(ProductDetailLoaded(product: product, similar: similar));
//       } catch (e) {
//         emit(ProductError(e.toString()));
//       }
//     });
//   }
// }
