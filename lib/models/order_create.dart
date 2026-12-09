import 'package:doggos_tpv/models/order_detail_create.dart';

class OrderCreate {
  final DateTime date;
  final double totalPrice;
  final num idFoodCart;
  final String clientName;
  final List<OrderDetailCreate> orderDetails;

  OrderCreate({
    required this.date,
    required this.totalPrice,
    required this.idFoodCart,
    required this.clientName,
    required this.orderDetails,
  });

  factory OrderCreate.fromJson(Map<String, dynamic> json) {
    return OrderCreate(
      date: DateTime.parse(json['date'] as String),
      totalPrice: (json['total'] as num).toDouble(),
      idFoodCart: (json['id_food_cart'] as num),
      clientName: json['customer_name'] as String,
      orderDetails: (json['sale_details'] as List<dynamic>)
          .map((detail) => OrderDetailCreate.fromJson(detail))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'date': date.toIso8601String(),
      'total': totalPrice,
      'id_food_cart': idFoodCart,
      'customer_name': clientName,
      'sale_details': orderDetails.map((detail) => detail.toJson()).toList(),
    };
  }
}

class OrderUpdate {
  final num id;
  final DateTime date;
  final double totalPrice;
  final num idFoodCart;
  final String clientName;
  final List<OrderDetailUpdate> orderDetails;

  OrderUpdate({
    required this.id,
    required this.date,
    required this.totalPrice,
    required this.idFoodCart,
    required this.clientName,
    required this.orderDetails,
  });

  Map<String, dynamic> toJson() {
    return {
      'date': date.toIso8601String(),
      'total': totalPrice,
      'id_food_cart': idFoodCart,
      'customer_name': clientName,
      'sale_details': orderDetails.map((detail) => detail.toJson()).toList(),
    };
  }
}
