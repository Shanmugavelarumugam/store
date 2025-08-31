class UserModel {
  final int id;
  final String name;
  final String email;
  final String token;
  final String? phoneNumber;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.token,
    this.phoneNumber,
  });

  // Updated fromJson to accept token + handle both "id" and "userId"
  factory UserModel.fromJson(Map<String, dynamic> json, String token) {
    return UserModel(
      id: (json['id'] ?? json['userId']) as int, // ✅ fixes null id
      name: json['name'] as String? ?? '', // fallback empty string
      email: json['email'] as String? ?? '',
      phoneNumber: json['phoneNumber'] as String?,
      token: token,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phoneNumber': phoneNumber,
      'token': token,
    };
  }
}
