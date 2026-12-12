class Product {
  final int id;
  final String name;
  final num price;
  final List<String> images;
  final String description;

  const Product(this.id, this.name, this.price, this.images, this.description);

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      json['id'],
      json['name'],
      json['price'],
      List<String>.from(json['images']),
      json['description'],
    );

  }
}
