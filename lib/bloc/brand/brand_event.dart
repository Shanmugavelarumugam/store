import 'package:equatable/equatable.dart';

abstract class BrandEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadBrands extends BrandEvent {}
