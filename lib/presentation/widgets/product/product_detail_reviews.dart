import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iconsax/iconsax.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:store/bloc/review/review_bloc.dart';
import 'package:store/bloc/review/review_event.dart';
import 'package:store/bloc/review/review_state.dart';
import 'package:store/data/models/review_model.dart';
import 'package:store/data/repositories/review_repository.dart';

class ProductDetailReviews extends StatefulWidget {
  final int productId;
  const ProductDetailReviews({super.key, required this.productId});

  @override
  State<ProductDetailReviews> createState() => _ProductDetailReviewsState();
}

class _ProductDetailReviewsState extends State<ProductDetailReviews> {
  final TextEditingController _commentController = TextEditingController();
  int _selectedRating = 0;
  late ReviewBloc _reviewBloc;
  bool _showAllReviews = false;

  int? _loggedInUserId;
  String? _loggedInUserName;

  @override
  void initState() {
    super.initState();
    _reviewBloc = ReviewBloc(ReviewRepository());
    _loadLoggedInUser();
    _reviewBloc.add(LoadReviews(widget.productId));
  }

  Future<void> _loadLoggedInUser() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _loggedInUserId = prefs.getInt('user_id') ?? 0;
      _loggedInUserName = prefs.getString('user_name') ?? "Current User";
    });
  }

  @override
  void dispose() {
    _reviewBloc.close();
    _commentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _reviewBloc,
      child: BlocBuilder<ReviewBloc, ReviewState>(
        builder: (context, state) {
          List<Review> reviews = [];
          double avgRating = 0;
          int reviewCount = 0;
          Map<int, int> ratingDistribution = {1: 0, 2: 0, 3: 0, 4: 0, 5: 0};

          if (state is ReviewLoaded) {
            reviews = state.reviews;
            reviewCount = reviews.length;

            // Calculate rating distribution
            for (var review in reviews) {
              ratingDistribution[review.rating] =
                  (ratingDistribution[review.rating] ?? 0) + 1;
            }
          }
          if (state is ReviewAverageLoaded) avgRating = state.averageRating;

          // Get only 3 reviews to show initially
          final displayedReviews =
              _showAllReviews ? reviews : reviews.take(3).toList();

          return SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header with rating summary
                  _buildRatingHeader(
                    avgRating,
                    reviewCount,
                    ratingDistribution,
                  ),
                  const SizedBox(height: 28),

                  // Reviews List
                  if (state is ReviewLoading)
                    _buildLoadingState()
                  else if (state is ReviewError)
                    _buildErrorState(state.message)
                  else
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (reviews.isNotEmpty)
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "Customer Reviews ($reviewCount)",
                                style: GoogleFonts.poppins(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                  color: const Color(0xFF1E293B),
                                ),
                              ),
                              if (reviews.length > 3 && !_showAllReviews)
                                TextButton(
                                  onPressed: () {
                                    setState(() {
                                      _showAllReviews = true;
                                    });
                                  },
                                  child: Text(
                                    "See All",
                                    style: GoogleFonts.poppins(
                                      color: const Color(0xFF6A5AE0),
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        const SizedBox(height: 16),

                        if (reviews.isEmpty)
                          _buildEmptyState()
                        else
                          Column(
                            children:
                                displayedReviews
                                    .map(
                                      (r) => Padding(
                                        padding: const EdgeInsets.only(
                                          bottom: 16.0,
                                        ),
                                        child: _reviewItem(r),
                                      ),
                                    )
                                    .toList(),
                          ),
                        const SizedBox(height: 24),

                        // Submit Section
                        _loggedInUserId == null
                            ? _buildLoadingUserState()
                            : _rateProductSection(),
                      ],
                    ),
                  const SizedBox(height: 32),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildRatingHeader(
    double avgRating,
    int reviewCount,
    Map<int, int> ratingDistribution,
  ) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 15,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              // Average rating
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    avgRating.toStringAsFixed(1),
                    style: GoogleFonts.poppins(
                      fontSize: 42,
                      fontWeight: FontWeight.w800,
                      color: const Color(0xFF6A5AE0),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: List.generate(
                      5,
                      (index) => Icon(
                        Icons.star_rounded,
                        color:
                            index < avgRating.round()
                                ? const Color(0xFFFFA726)
                                : Colors.grey.shade300,
                        size: 22,
                      ),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    "$reviewCount Reviews",
                    style: GoogleFonts.poppins(
                      fontSize: 13,
                      color: Colors.grey.shade600,
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 24),
              // Vertical divider
              Container(width: 1, height: 80, color: Colors.grey.shade300),
              const SizedBox(width: 24),
              // Rating distribution
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Rating Distribution",
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF1E293B),
                      ),
                    ),
                    const SizedBox(height: 8),
                    ...List.generate(5, (index) {
                      final rating = 5 - index;
                      final count = ratingDistribution[rating] ?? 0;
                      final percentage =
                          reviewCount > 0 ? (count / reviewCount) * 100 : 0;

                      return Padding(
                        padding: const EdgeInsets.only(bottom: 6),
                        child: Row(
                          children: [
                            Text(
                              "$rating",
                              style: GoogleFonts.poppins(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: Colors.grey.shade700,
                              ),
                            ),
                            const SizedBox(width: 4),
                            const Icon(
                              Icons.star_rounded,
                              size: 14,
                              color: Color(0xFFFFA726),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: LinearProgressIndicator(
                                value:
                                    reviewCount > 0 ? count / reviewCount : 0,
                                backgroundColor: Colors.grey.shade200,
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  const Color(0xFFFFA726).withOpacity(0.7),
                                ),
                                borderRadius: BorderRadius.circular(4),
                                minHeight: 6,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              "$count",
                              style: GoogleFonts.poppins(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: Colors.grey.shade600,
                              ),
                            ),
                          ],
                        ),
                      );
                    }).reversed.toList(),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Divider(color: Colors.grey.shade300),
          const SizedBox(height: 16),
          Text(
            "Share your experience with this product",
            style: GoogleFonts.poppins(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: const Color(0xFF6A5AE0),
            ),
          ),
        ],
      ),
    );
  }

  Widget _reviewItem(Review review) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // User info
              Expanded(
                child: Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: const Color(0xFF6A5AE0).withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Iconsax.user,
                        color: const Color(0xFF6A5AE0),
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            review.userName,
                            style: GoogleFonts.poppins(
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                              color: const Color(0xFF1E293B),
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 2),
                          Text(
                            review.createdAt,
                            style: GoogleFonts.poppins(
                              fontSize: 11,
                              color: Colors.grey.shade500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              // Stars
              Row(
                children: List.generate(
                  5,
                  (i) => Icon(
                    Icons.star_rounded,
                    size: 16,
                    color:
                        i < review.rating
                            ? const Color(0xFFFFA726)
                            : Colors.grey.shade300,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            review.comment,
            style: GoogleFonts.poppins(
              fontSize: 14,
              color: const Color(0xFF475569),
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _rateProductSection() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Add Your Review",
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF1E293B),
            ),
          ),
          const SizedBox(height: 16),
          Center(
            child: Column(
              children: [
                Text(
                  "How would you rate this product?",
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: Colors.grey.shade600,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    5,
                    (index) => GestureDetector(
                      onTap: () {
                        setState(() {
                          _selectedRating = index + 1;
                        });
                      },
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        child: Icon(
                          Icons.star_rounded,
                          size: 36,
                          color:
                              index < _selectedRating
                                  ? const Color(0xFFFFA726)
                                  : Colors.grey.shade300,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  _selectedRating == 0
                      ? "Tap to rate"
                      : "${_selectedRating.toString()} Star${_selectedRating > 1 ? 's' : ''}",
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF6A5AE0),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: _commentController,
            maxLines: 3,
            decoration: InputDecoration(
              hintText: "Share your experience with this product...",
              hintStyle: GoogleFonts.poppins(
                fontSize: 14,
                color: Colors.grey.shade500,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: Colors.grey.shade300),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(
                  color: Color(0xFF6A5AE0),
                  width: 1.5,
                ),
              ),
              contentPadding: const EdgeInsets.all(16),
            ),
            style: GoogleFonts.poppins(
              fontSize: 14,
              color: const Color(0xFF1E293B),
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              onPressed:
                  (_selectedRating == 0 || _commentController.text.isEmpty)
                      ? null
                      : () {
                        final review = Review(
                          id: 0,
                          productId: widget.productId,
                          userId: _loggedInUserId!,
                          userName: _loggedInUserName ?? "Current User",
                          rating: _selectedRating,
                          comment: _commentController.text,
                          createdAt: DateTime.now().toIso8601String(),
                          updatedAt: DateTime.now().toIso8601String(),
                        );
                        _reviewBloc.add(AddReview(review));
                        _commentController.clear();
                        setState(() => _selectedRating = 0);

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              "Thank you for your review!",
                              style: GoogleFonts.poppins(),
                            ),
                            backgroundColor: const Color(0xFF00B894),
                            behavior: SnackBarBehavior.floating,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        );
                      },
              style: ElevatedButton.styleFrom(
                backgroundColor:
                    (_selectedRating == 0 || _commentController.text.isEmpty)
                        ? Colors.grey.shade300
                        : const Color(0xFF6A5AE0),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 0,
              ),
              child: Text(
                "Submit Review",
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w600,
                  fontSize: 15,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLoadingState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 40.0),
        child: Column(
          children: [
            CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(
                const Color(0xFF6A5AE0),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              "Loading reviews...",
              style: GoogleFonts.poppins(
                color: Colors.grey.shade600,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildErrorState(String message) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 24.0),
      child: Column(
        children: [
          Icon(
            Icons.error_outline_rounded,
            size: 48,
            color: Colors.grey.shade400,
          ),
          const SizedBox(height: 16),
          Text(
            "Couldn't load reviews",
            style: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF1E293B),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            message,
            style: GoogleFonts.poppins(
              color: Colors.grey.shade600,
              fontSize: 14,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 24.0),
      child: Column(
        children: [
          Icon(Icons.reviews_outlined, size: 56, color: Colors.grey.shade300),
          const SizedBox(height: 16),
          Text(
            "No reviews yet",
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF1E293B),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            "Be the first to share your thoughts about this product",
            style: GoogleFonts.poppins(
              color: Colors.grey.shade600,
              fontSize: 14,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildLoadingUserState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 20.0),
        child: CircularProgressIndicator(
          valueColor: AlwaysStoppedAnimation<Color>(const Color(0xFF6A5AE0)),
        ),
      ),
    );
  }
}
