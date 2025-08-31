import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:store/data/models/cart_model.dart';
import 'package:store/data/repositories/cart_repository.dart';
import 'cart_event.dart';
import 'cart_state.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  final CartRepository repository;

  CartBloc(this.repository) : super(CartInitial()) {
    on<LoadCart>(_onLoadCart);
    on<AddToCartEvent>(_onAddToCart);
    on<UpdateCartEvent>(_onUpdateCart);
    on<RemoveCartEvent>(_onRemoveCart);
    on<ClearCartEvent>(_onClearCart);
  }

  Future<void> _onLoadCart(LoadCart event, Emitter<CartState> emit) async {
    print('👉 LoadCart event received for userId: ${event.userId}');
    emit(CartLoading());
    try {
      final cartItems = await repository.getCartByUserId(event.userId);
      print('✅ Loaded ${cartItems.length} cart items');
      emit(CartLoaded(cartItems));
    } catch (e) {
      print('❌ Failed to load cart: $e');
      emit(CartError(e.toString()));
    }
  }

  Future<void> _onAddToCart(
    AddToCartEvent event,
    Emitter<CartState> emit,
  ) async {
    print(
      '👉 AddToCartEvent received: userId=${event.userId}, productId=${event.productId}, quantity=${event.quantity}',
    );
    try {
      await repository.addToCart(event.userId, event.productId, event.quantity);
      print('✅ Added productId ${event.productId} to cart');
      final cartItems = await repository.getCartByUserId(event.userId);
      print('📦 Cart now has ${cartItems.length} items');
      emit(CartLoaded(cartItems));
    } catch (e) {
      print('❌ Failed to add to cart: $e');
      emit(CartError(e.toString()));
    }
  }

  Future<void> _onUpdateCart(
    UpdateCartEvent event,
    Emitter<CartState> emit,
  ) async {
    print(
      '👉 UpdateCartEvent received: cartId=${event.cartId}, quantity=${event.quantity}',
    );
    if (state is CartLoaded) {
      try {
        await repository.updateCartItem(event.cartId, event.quantity);
        print('✅ Updated cartId ${event.cartId} to quantity ${event.quantity}');
        final current = state as CartLoaded;
        final updatedCart =
            current.cartItems.map((item) {
              if (item.id == event.cartId) {
                return CartModel(
                  id: item.id,
                  userId: item.userId,
                  productId: item.productId,
                  quantity: event.quantity,
                  price: item.product!.price * event.quantity,
                  createdAt: item.createdAt,
                  updatedAt: DateTime.now(),
                  product: item.product,
                );
              }
              return item;
            }).toList();
        emit(CartLoaded(updatedCart));
      } catch (e) {
        print('❌ Failed to update cart: $e');
        emit(CartError(e.toString()));
      }
    }
  }

  Future<void> _onRemoveCart(
    RemoveCartEvent event,
    Emitter<CartState> emit,
  ) async {
    print('👉 RemoveCartEvent received: cartId=${event.cartId}');
    if (state is CartLoaded) {
      try {
        await repository.removeCartItem(event.cartId);
        print('✅ Removed cartId ${event.cartId} from cart');
        final current = state as CartLoaded;
        final updatedCart =
            current.cartItems.where((item) => item.id != event.cartId).toList();
        print('📦 Cart now has ${updatedCart.length} items');
        emit(CartLoaded(updatedCart));
      } catch (e) {
        print('❌ Failed to remove from cart: $e');
        emit(CartError(e.toString()));
      }
    }
  }

  Future<void> _onClearCart(
    ClearCartEvent event,
    Emitter<CartState> emit,
  ) async {
    print('👉 ClearCartEvent received for userId: ${event.userId}');
    try {
      await repository.clearCart(event.userId);
      print('✅ Cleared all cart items for userId ${event.userId}');
      emit(CartLoaded([]));
    } catch (e) {
      print('❌ Failed to clear cart: $e');
      emit(CartError(e.toString()));
    }
  }
}
