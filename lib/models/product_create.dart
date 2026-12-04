class ProductCreate {
  final String name;
  final double price;
  final String description;
  final String imageUrl;
  final num currentStock;

  ProductCreate({
    required this.name,
    required this.price,
    required this.description,
    required this.imageUrl,
    required this.currentStock,
  });

  factory ProductCreate.fromJson(Map<String, dynamic> json) {
    return ProductCreate(
      name: json['name'] as String,
      price: (json['sale_price'] as num).toDouble(),
      description: json['description'] as String,
      imageUrl: json['img'] as String,
      currentStock: json['current_stock'] as num,
    );
  }
}
