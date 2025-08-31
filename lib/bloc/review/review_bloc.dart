import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:store/data/repositories/review_repository.dart';
import 'review_event.dart';
import 'review_state.dart';

class ReviewBloc extends Bloc<ReviewEvent, ReviewState> {
  final ReviewRepository repository;

  ReviewBloc(this.repository) : super(ReviewInitial()) {
    // Load Reviews
    on<LoadReviews>((event, emit) async {
      print("LoadReviews event received for productId: ${event.productId}");
      emit(ReviewLoading());
      try {
        final reviews = await repository.getReviewsByProduct(event.productId);
        print("Fetched ${reviews.length} reviews from repository");
        emit(ReviewLoaded(reviews));
      } catch (e) {
        print("Error loading reviews: $e");
        emit(ReviewError(e.toString()));
      }
    });

    // Add Review
    on<AddReview>((event, emit) async {
      print(
        "AddReview event received for productId: ${event.review.productId}",
      );
      try {
        await repository.postReview(event.review);
        print("Review posted successfully: ${event.review.comment}");
        add(LoadReviews(event.review.productId)); // reload reviews
      } catch (e) {
        print("Error adding review: $e");
        emit(ReviewError(e.toString()));
      }
    });

    // Update Review
    on<UpdateReviewEvent>((event, emit) async {
      print("UpdateReviewEvent received for reviewId: ${event.review.id}");
      try {
        await repository.updateReview(event.review);
        print("Review updated successfully: ${event.review.id}");
        add(LoadReviews(event.review.productId));
      } catch (e) {
        print("Error updating review: $e");
        emit(ReviewError(e.toString()));
      }
    });

    // Delete Review
    on<DeleteReviewEvent>((event, emit) async {
      print("DeleteReviewEvent received for reviewId: ${event.reviewId}");
      try {
        await repository.deleteReview(event.reviewId);
        print("Review deleted successfully: ${event.reviewId}");
        // Optionally reload reviews after delete
      } catch (e) {
        print("Error deleting review: $e");
        emit(ReviewError(e.toString()));
      }
    });

    // Load Average Rating
    on<LoadAverageRating>((event, emit) async {
      print(
        "LoadAverageRating event received for productId: ${event.productId}",
      );
      try {
        final avg = await repository.getAverageRating(event.productId);
        print("Average rating fetched: $avg");
        emit(ReviewAverageLoaded(avg));
      } catch (e) {
        print("Error fetching average rating: $e");
        emit(ReviewError(e.toString()));
      }
    });
  }
}
