import 'package:doggos_tpv/models/product_response.dart';

class OrderDetailResponse {
  final num id;
  final num quantity;
  final double priceAtSale;
  final num idProduct;

  OrderDetailResponse({
    required this.id,
    required this.quantity,
    required this.priceAtSale,
    required this.idProduct,
  });

  factory OrderDetailResponse.fromJson(Map<String, dynamic> json) {
    return OrderDetailResponse(
      id: json['id'] as num,
      quantity: json['quantity'] as num,
      priceAtSale: (json['price_at_sale'] as num).toDouble(),
      idProduct: json['id_product'] as num,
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
