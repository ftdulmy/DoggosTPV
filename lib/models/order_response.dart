import 'package:doggos_tpv/models/product_response.dart';

enum OrderStatus { preparing, ready, delivered }

class Order {
  final num id;
  final DateTime date;
  final num idFoodCart;
  final String customerName;
  final List<OrderDetailResponse> orderDetails;
  final double totalPrice;
  final OrderStatus status;

  Order({
    required this.id,
    required this.date,
    required this.idFoodCart,
    required this.customerName,
    required this.orderDetails,
    required this.totalPrice,
    required this.status,
  });

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      id: json['id'] as num,
      date: DateTime.parse(json['date'] as String),
      idFoodCart: json['id_food_cart'] as num,
      customerName: json['customer_name'] as String,
      orderDetails: (json['sale_details'] as List<dynamic>)
          .map((detail) => OrderDetailResponse.fromJson(detail))
          .toList(),
      totalPrice: (json['total_price'] as num).toDouble(),
      status: _parseOrderStatus(json['status'] as String),
    );
  }

  static OrderStatus _parseOrderStatus(String json) {
    switch (json) {
      case 'preparing':
        return OrderStatus.preparing;
      case 'ready':
        return OrderStatus.ready;
      case 'delivered':
        return OrderStatus.delivered;
      default:
        throw Exception('Unknown order status: $json');
    }
  }
}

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
