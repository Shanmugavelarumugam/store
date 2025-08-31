class ProductModel {
  final int id;
  final String name;
  final double price;
  final String image;

  ProductModel({
    required this.id,
    required this.name,
    required this.price,
    required this.image,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'],
      name: json['name'],
      price: (json['price'] as num).toDouble(),
      image: json['image'] ?? "",
    );
  }
}

class CartModel {
  final int id;
  final int userId;
  final int productId;
  final int quantity;
  final double price;
  final DateTime createdAt;
  final DateTime updatedAt;
  final ProductModel? product;

  CartModel({
    required this.id,
    required this.userId,
    required this.productId,
    required this.quantity,
    required this.price,
    required this.createdAt,
    required this.updatedAt,
    this.product,
  });

  factory CartModel.fromJson(Map<String, dynamic> json) {
    return CartModel(
      id: json['id'],
      userId: json['userId'],
      productId: json['productId'],
      quantity: json['quantity'],
      price: (json['price'] as num).toDouble(),
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
      product:
          json['Product'] != null
              ? ProductModel.fromJson(json['Product'])
              : null,
    );
  }
}
