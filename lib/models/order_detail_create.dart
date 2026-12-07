class OrderDetailCreate {
  final num quantity;
  final double priceAtSale;
  final num idOrder;
  final num idProduct;

  OrderDetailCreate({
    required this.quantity,
    required this.priceAtSale,
    required this.idOrder,
    required this.idProduct,
  });

  factory OrderDetailCreate.fromJson(Map<String, dynamic> json) {
    return OrderDetailCreate(
      quantity: json['quantity'] as num,
      priceAtSale: (json['price_at_sale'] as num).toDouble(),
      idOrder: (json['id_sale'] as num),
      idProduct: json['id_product'] as num,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'quantity': quantity,
      'price_at_sale': priceAtSale,
      'id_sale': idOrder,
      'id_product': idProduct,
    };
  }
}

class OrderDetailUpdate {
  final num id;
  final num quantity;
  final double priceAtSale;
  final num idOrder;
  final num idProduct;

  OrderDetailUpdate({
    required this.id,
    required this.quantity,
    required this.priceAtSale,
    required this.idOrder,
    required this.idProduct,
  });

  factory OrderDetailUpdate.fromJson(Map<String, dynamic> json) {
    return OrderDetailUpdate(
      id: (json['id'] as num),
      quantity: json['quantity'] as num,
      priceAtSale: (json['price_at_sale'] as num).toDouble(),
      idOrder: (json['id_sale'] as num),
      idProduct: json['id_product'] as num,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'quantity': quantity,
      'price_at_sale': priceAtSale,
      'id_sale': idOrder,
      'id_product': idProduct,
    };
  }
}
