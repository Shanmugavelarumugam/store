import 'package:equatable/equatable.dart';
import 'package:store/data/models/review_model.dart';

abstract class ReviewEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadReviews extends ReviewEvent {
  final int productId;
  LoadReviews(this.productId);

  @override
  List<Object?> get props => [productId];
}

class AddReview extends ReviewEvent {
  final Review review;
  AddReview(this.review);

  @override
  List<Object?> get props => [review];
}

class UpdateReviewEvent extends ReviewEvent {
  final Review review;
  UpdateReviewEvent(this.review);

  @override
  List<Object?> get props => [review];
}

class DeleteReviewEvent extends ReviewEvent {
  final int reviewId;
  DeleteReviewEvent(this.reviewId);

  @override
  List<Object?> get props => [reviewId];
}

class LoadAverageRating extends ReviewEvent {
  final int productId;
  LoadAverageRating(this.productId);

  @override
  List<Object?> get props => [productId];
}
