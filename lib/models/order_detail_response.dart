import 'package:doggos_tpv/models/product_response.dart';

class OrderDetailResponse {
  final num idProduct;
  final num quantity;
  final double priceAtSale;
  final String productName;
  final String imageUrl;

  OrderDetailResponse({
    required this.idProduct,
    required this.quantity,
    required this.priceAtSale,
    required this.productName,
    required this.imageUrl,
  });

  factory OrderDetailResponse.fromJson(Map<String, dynamic> json) {
    return OrderDetailResponse(
      idProduct: json['id_product'] as num,
      quantity: json['quantity'] as num,
      priceAtSale: (json['price_at_sale'] as num).toDouble(),
      productName: json['name_product'] as String,
      imageUrl: json['img_product'] as String,
    );
  }
}

class OrderDetail {
  final num id;
  final num quantity;
  final double priceAtSale;
  final num idOrder;
  final Product product;

  OrderDetail({
    required this.id,
    required this.quantity,
    required this.priceAtSale,
    required this.idOrder,
    required this.product,
  });

  factory OrderDetail.fromJson(Map<String, dynamic> json) {
    return OrderDetail(
      id: json['id'] as num,
      quantity: json['quantity'] as num,
      priceAtSale: (json['price_at_sale'] as num).toDouble(),
      idOrder: json['id_order'] as num,
      product: Product.fromJson(json['product'] as Map<String, dynamic>),
    );
  }
}
