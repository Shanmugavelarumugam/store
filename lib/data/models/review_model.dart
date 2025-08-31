class Review {
  final int id;
  final int productId;
  final int userId;
  final int rating;
  final String comment;
  final String createdAt;
  final String updatedAt;
  final String userName;

  Review({
    required this.id,
    required this.productId,
    required this.userId,
    required this.rating,
    required this.comment,
    required this.createdAt,
    required this.updatedAt,
    required this.userName,
  });

  factory Review.fromJson(Map<String, dynamic> json) {
    return Review(
      id: json['id'],
      productId: json['productId'],
      userId: json['userId'],
      rating: json['rating'],
      comment: json['comment'],
      createdAt: json['createdAt'],
      updatedAt: json['updatedAt'],
      userName: json['user'] != null ? json['user']['name'] : 'Unknown',
    );
  }

  Map<String, dynamic> toJson() => {
    "productId": productId,
    "userId": userId,
    "rating": rating,
    "comment": comment,
  };
}
