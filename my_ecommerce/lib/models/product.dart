class Product {
  // Product stores basic information about one item.
  const Product({
    required this.id,
    required this.name,
    required this.price,
    required this.image,
    required this.category,
  });

  final String id;
  final String name;

  final int price;
  final String image;
  final String category;

  // Convert this product to a simple saved map.
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'price': price,
      'image': image,
      'category': category,
    };
  }

  // Read one product from a saved map.
  static Product fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as String,
      name: json['name'] as String,
      price: json['price'] as int,
      image: json['image'] as String,
      category: json['category'] as String,
    );
  }
}
