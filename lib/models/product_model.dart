class Product {
  final int id;
  final String title;
  final double price;
  final String? image;
  final String? description;

  Product({
    required this.id,
    required this.title,
    required this.price,
    this.image,
    this.description,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] ?? 0,
      title: json['title'] ?? json['name'] ?? 'Unknown Product',
      price: (json['price'] ?? 0.0).toDouble(),
      image: json['image'] ?? json['thumbnail'],
      description: json['description'],
    );
  }
}

