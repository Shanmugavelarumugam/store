class Brand {
  final int id;
  final String name;
  final String slug;
  final String logo;
  final String description;
  final bool isFeatured;

  Brand({
    required this.id,
    required this.name,
    required this.slug,
    required this.logo,
    required this.description,
    required this.isFeatured,
  });

  factory Brand.fromJson(Map<String, dynamic> json) {
    return Brand(
      id: json['id'],
      name: json['name'],
      slug: json['slug'],
      logo: json['logo'],
      description: json['description'],
      isFeatured: json['isFeatured'] ?? false,
    );
  }
}
