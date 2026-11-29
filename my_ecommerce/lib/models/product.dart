class Product {
  const Product({
    required this.id,
    required this.name,
    required this.price,
    required this.image,
    required this.category,
  });

  final String id;
  final String name;

  /// Price in whole rupees.
  final int price;
  final String image;
  final String category;

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'price': price,
        'image': image,
        'category': category,
      };

  factory Product.fromJson(Map<String, dynamic> json) => Product(
        id: json['id'] as String,
        name: json['name'] as String,
        price: json['price'] as int,
        image: json['image'] as String,
        category: json['category'] as String,
      );
}
