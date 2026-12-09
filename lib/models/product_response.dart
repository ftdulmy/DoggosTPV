class Product {
  final num id;
  final String name;
  final double price;
  final String description;
  final String imageUrl;
  final num currentStock;

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.description,
    required this.imageUrl,
    required this.currentStock,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as num,
      name: json['name'] as String,
      price: (json['sale_price'] as num).toDouble(),
      description: json['description'] as String,
      imageUrl: json['img'] as String,
      currentStock: json['current_stock'] as num,
    );
  }
}
