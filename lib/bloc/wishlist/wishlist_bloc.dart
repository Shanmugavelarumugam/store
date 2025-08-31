import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:store/data/repositories/wishlist_repository.dart';
import 'wishlist_event.dart';
import 'wishlist_state.dart';

class WishlistBloc extends Bloc<WishlistEvent, WishlistState> {
  final WishlistRepository repository;

  WishlistBloc(this.repository) : super(WishlistInitial()) {
    on<LoadWishlist>(_onLoadWishlist);
    on<AddWishlistItem>(_onAddWishlistItem);
    on<RemoveWishlistItem>(_onRemoveWishlistItem);
    on<ClearWishlist>(_onClearWishlist);
  }

  Future<void> _onLoadWishlist(
    LoadWishlist event,
    Emitter<WishlistState> emit,
  ) async {
    print("➡️ Event: LoadWishlist(userId: ${event.userId})");
    emit(WishlistLoading());
    try {
      final items = await repository.getWishlistByUserId(event.userId);
      print("✅ Wishlist loaded with ${items.length} items");
      emit(WishlistLoaded(items));
    } catch (e) {
      print("❌ Error loading wishlist: $e");
      emit(WishlistError(e.toString()));
    }
  }

  Future<void> _onAddWishlistItem(
    AddWishlistItem event,
    Emitter<WishlistState> emit,
  ) async {
    print(
      "➡️ Event: AddWishlistItem(userId: ${event.userId}, productId: ${event.productId})",
    );
    try {
      await repository.addToWishlist(event.userId, event.productId);
      print("✅ Product ${event.productId} added to wishlist");
      add(LoadWishlist(event.userId)); // reload wishlist
    } catch (e) {
      print("❌ Error adding item: $e");
      emit(WishlistError(e.toString()));
    }
  }

  Future<void> _onRemoveWishlistItem(
    RemoveWishlistItem event,
    Emitter<WishlistState> emit,
  ) async {
    print(
      "➡️ Event: RemoveWishlistItem(userId: ${event.userId}, productId: ${event.productId})",
    );
    try {
      await repository.removeFromWishlist(event.userId, event.productId);
      print("✅ Product ${event.productId} removed from wishlist");
      add(LoadWishlist(event.userId)); // reload wishlist
    } catch (e) {
      print("❌ Error removing item: $e");
      emit(WishlistError(e.toString()));
    }
  }

  Future<void> _onClearWishlist(
    ClearWishlist event,
    Emitter<WishlistState> emit,
  ) async {
    print("➡️ Event: ClearWishlist(userId: ${event.userId})");
    emit(WishlistLoading()); // show loading indicator in UI

    try {
      // 1️⃣ Clear wishlist on server
      await repository.clearWishlist(event.userId);
      print("✅ Wishlist cleared for user ${event.userId}");

      // 2️⃣ Re-fetch updated wishlist from API
      final updatedWishlist = await repository.getWishlistByUserId(
        event.userId,
      );
      print(
        "🔄 Fetched updated wishlist. Items count: ${updatedWishlist.length}",
      );

      // 3️⃣ Emit updated state
      emit(WishlistLoaded(updatedWishlist));

      // Optional: show debug SnackBar or message (UI listener can handle)
      print("🎉 UI should now update to show empty wishlist or new items.");
    } catch (e) {
      print("❌ Error clearing wishlist: $e");
      emit(WishlistError(e.toString()));
    }
  }

}
