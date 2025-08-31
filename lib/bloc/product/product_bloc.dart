import 'package:flutter_bloc/flutter_bloc.dart';
import 'product_event.dart';
import 'product_state.dart';
import 'package:store/data/repositories/product_repository.dart';
import 'package:store/data/models/product_model.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  final ProductRepository repository;
  List<Product> allProducts = []; // 👈 keep track here too

  ProductBloc(this.repository) : super(ProductInitial()) {
    // Load all products
    on<LoadProducts>((event, emit) async {
      print('💡 LoadProducts event triggered');
      emit(ProductLoading());
      try {
        print('📝 Fetching all products from ${repository.baseUrl}');
        final products = await repository.fetchAllProducts();
        allProducts = products; // 👈 store
        print('✅ Fetched ${products.length} products');
        emit(ProductLoaded(products));
      } catch (e) {
        print('❌ Error fetching all products: $e');
        emit(ProductError(e.toString()));
      }
    });

    // Load top viewed
    on<LoadTopViewed>((event, emit) async {
      print('💡 LoadTopViewed event triggered');
      emit(ProductLoading());
      try {
        final products = await repository.fetchTopViewed();
        allProducts = products; // 👈 store
        print('✅ Fetched ${products.length} top viewed products');
        emit(ProductLoaded(products));
      } catch (e) {
        print('❌ Error fetching top viewed products: $e');
        emit(ProductError(e.toString()));
      }
    });

    // Load top selling
    on<LoadTopSelling>((event, emit) async {
      print('💡 LoadTopSelling event triggered');
      emit(ProductLoading());
      try {
        final products = await repository.fetchTopSelling();
        allProducts = products; // 👈 store
        print('✅ Fetched ${products.length} top selling products');
        emit(ProductLoaded(products));
      } catch (e) {
        print('❌ Error fetching top selling products: $e');
        emit(ProductError(e.toString()));
      }
    });

    // Load product by ID + Similar
    on<LoadProductById>((event, emit) async {
      print(
        '💡 LoadProductById event triggered for productId: ${event.productId}',
      );
      emit(ProductDetailLoading());
      try {
        final product = await repository.fetchProductById(event.productId);
        final similar = await repository.fetchSimilarProducts(event.productId);

        print('✅ Product details fetched: ${product.name}');
        print('✅ Similar products fetched: ${similar.length} items');

        emit(
          ProductDetailLoaded(
            product: product,
            similar: similar,
            allProducts: allProducts, // 👈 pass cached list
          ),
        );
      } catch (e) {
        print('❌ Error fetching product with ID ${event.productId}: $e');
        emit(ProductError(e.toString()));
      }
    });
  }
}
