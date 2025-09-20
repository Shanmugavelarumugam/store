import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:store/data/repositories/brand_repository.dart';
import 'brand_event.dart';
import 'brand_state.dart';

class BrandBloc extends Bloc<BrandEvent, BrandState> {
  final BrandRepository repository;

  BrandBloc({required this.repository}) : super(BrandInitial()) {
    on<LoadBrands>((event, emit) async {
      print("🟢 Event received: LoadBrands");
      emit(BrandLoading());
      print("⏳ State: BrandLoading");

      try {
        final brands = await repository.getAllBrands();
        print("✅ Brands loaded: ${brands.length} items");
        emit(BrandLoaded(brands));
        print("📦 State: BrandLoaded");
      } catch (e) {
        print("❌ Error loading brands: $e");
        emit(BrandError(e.toString()));
        print("🚨 State: BrandError");
      }
    });
  }
}
