class Product {
  final int id;
  final String name;
  final String slug;
  final String shortDescription;
  final String description;
  final String image;
  final double price;
  final int stock;
  final String sku;
  final List<String> tagline; // <-- NEW
  final String category;
  final int? brandId; // <-- FIXED
  final String subcategory;
  final double discount;
  final bool isAvailable;
  final int viewCount;
  final int soldCount;
  final double averageRating;
  final bool isFeatured;
  final bool isDeleted;
  final String createdBy;
  final DateTime createdAt;
  final DateTime updatedAt;

  // optional: similar products
  final List<Product>? similar;

  Product({
    required this.id,
    required this.name,
    required this.slug,
    required this.shortDescription,
    required this.description,
    required this.image,
    required this.price,
    required this.stock,
    required this.sku,
    required this.tagline,
    required this.category,
    required this.brandId,
    required this.subcategory,
    required this.discount,
    required this.isAvailable,
    required this.viewCount,
    required this.soldCount,
    required this.averageRating,
    required this.isFeatured,
    required this.isDeleted,
    required this.createdBy,
    required this.createdAt,
    required this.updatedAt,
    this.similar,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      name: json['name'],
      slug: json['slug'],
      shortDescription: json['shortDescription'],
      description: json['description'],
      image: json['image'],
      price: (json['price'] as num).toDouble(),
      stock: json['stock'],
      sku: json['sku'],
      tagline: List<String>.from(json['tagline'] ?? []), // <-- handles list
      category: json['category'],
      brandId: json['brandId'], // <-- now matches JSON
      subcategory: json['subcategory'],
      discount: (json['discount'] as num).toDouble(),
      isAvailable: json['isAvailable'],
      viewCount: json['viewCount'],
      soldCount: json['soldCount'],
      averageRating: (json['averageRating'] as num).toDouble(),
      isFeatured: json['isFeatured'],
      isDeleted: json['isDeleted'],
      createdBy: json['createdBy'],
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
      similar:
          (json['similar'] as List<dynamic>?)
              ?.map((e) => Product.fromJson(e))
              .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "name": name,
      "slug": slug,
      "shortDescription": shortDescription,
      "description": description,
      "image": image,
      "price": price,
      "stock": stock,
      "sku": sku,
      "tagline": tagline, // <-- added
      "category": category,
      "brandId": brandId, // <-- fixed
      "subcategory": subcategory,
      "discount": discount,
      "isAvailable": isAvailable,
      "viewCount": viewCount,
      "soldCount": soldCount,
      "averageRating": averageRating,
      "isFeatured": isFeatured,
      "isDeleted": isDeleted,
      "createdBy": createdBy,
      "createdAt": createdAt.toIso8601String(),
      "updatedAt": updatedAt.toIso8601String(),
      "similar": similar?.map((e) => e.toJson()).toList(),
    };
  }
}
