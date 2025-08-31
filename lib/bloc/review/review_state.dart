import 'package:equatable/equatable.dart';
import 'package:store/data/models/review_model.dart';

abstract class ReviewState extends Equatable {
  @override
  List<Object?> get props => [];
}

class ReviewInitial extends ReviewState {}

class ReviewLoading extends ReviewState {}

class ReviewLoaded extends ReviewState {
  final List<Review> reviews;
  ReviewLoaded(this.reviews);

  @override
  List<Object?> get props => [reviews];
}

class ReviewError extends ReviewState {
  final String message;
  ReviewError(this.message);

  @override
  List<Object?> get props => [message];
}

class ReviewAverageLoaded extends ReviewState {
  final double averageRating;
  ReviewAverageLoaded(this.averageRating);

  @override
  List<Object?> get props => [averageRating];
}
