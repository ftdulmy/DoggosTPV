import 'package:doggos_tpv/models/order_detail_response.dart';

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
      customerName:
          (json['client_name'] ?? json['customer_name'] ?? '') as String,
      orderDetails: (json['sale_details'] as List<dynamic>)
          .map(
            (item) =>
                OrderDetailResponse.fromJson(item as Map<String, dynamic>),
          )
          .toList(),
      totalPrice: (json['total_price'] as num).toDouble(),
      status: OrderStatus.preparing,
    );
  }

  Order copyWith({OrderStatus? status}) {
    return Order(
      id: id,
      date: date,
      idFoodCart: idFoodCart,
      customerName: customerName,
      orderDetails: orderDetails,
      totalPrice: totalPrice,
      status: status ?? this.status,
    );
  }
}
