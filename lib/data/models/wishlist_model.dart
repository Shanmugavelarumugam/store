// import 'dart:convert';

// class WishlistItem {
//   final int id;
//   final int userId;
//   final int productId;
//   final DateTime createdAt;
//   final DateTime updatedAt;

//   WishlistItem({
//     required this.id,
//     required this.userId,
//     required this.productId,
//     required this.createdAt,
//     required this.updatedAt,
//   });

//   factory WishlistItem.fromJson(Map<String, dynamic> json) {
//     print("📦 Decoding WishlistItem from JSON: $json");
//     return WishlistItem(
//       id: json['id'] as int,
//       userId: json['userId'] as int,
//       productId: json['productId'] as int,
//       createdAt: DateTime.parse(json['createdAt'] as String),
//       updatedAt: DateTime.parse(json['updatedAt'] as String),
//     );
//   }

//   Map<String, dynamic> toJson() {
//     final data = {
//       'id': id,
//       'userId': userId,
//       'productId': productId,
//       'createdAt': createdAt.toIso8601String(),
//       'updatedAt': updatedAt.toIso8601String(),
//     };
//     print("📦 Encoding WishlistItem to JSON: $data");
//     return data;
//   }

//   static WishlistItem fromJsonString(String jsonString) {
//     print("📦 Decoding WishlistItem from JSON string: $jsonString");
//     final data = jsonDecode(jsonString);
//     return WishlistItem.fromJson(data);
//   }

//   String toJsonString() {
//     final jsonString = jsonEncode(toJson());
//     print("📦 WishlistItem to JSON string: $jsonString");
//     return jsonString;
//   }
// }
