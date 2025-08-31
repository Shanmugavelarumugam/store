class SearchProduct {
  final int id;
  final String name;
  final String image;
  final double price;

  SearchProduct({
    required this.id,
    required this.name,
    required this.image,
    required this.price,
  });

  factory SearchProduct.fromJson(Map<String, dynamic> json) {
    return SearchProduct(
      id: json['id'],
      name: json['name'],
      image: json['image'],
      price: (json['price'] as num).toDouble(),
    );
  }
}

class SearchHistoryItem {
  final int id;
  final int userId;
  final String query;

  SearchHistoryItem({
    required this.id,
    required this.userId,
    required this.query,
  });

  factory SearchHistoryItem.fromJson(Map<String, dynamic> json) {
    return SearchHistoryItem(
      id: json['id'],
      userId: json['userId'],
      query: json['query'],
    );
  }
}
