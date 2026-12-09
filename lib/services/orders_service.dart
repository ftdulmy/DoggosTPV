import 'dart:convert';

import 'package:doggos_tpv/base/abstract_service_handler.dart';
import 'package:doggos_tpv/models/order_create.dart';
import 'package:doggos_tpv/models/order_detail_response.dart';
import 'package:doggos_tpv/models/order_response.dart';
import 'package:doggos_tpv/api/orders.dart';
import 'package:flutter/material.dart';

class OrdersService extends AbstractServiceHandler<void, List<Order>> {
  final OrdersApi ordersApi;

  OrdersService({required this.ordersApi});

  // Atajo de conveniencia: delega en execute()
  Future<List<Order>> getOrders() {
    return execute(null);
  }

  // Lógica principal: llama al API de productos y convierte la lista del JSON en objetos Product
  @override
  Future<List<Order>> doExecute(void input) async {
    final body = await ordersApi.execute(null);
    final orders = jsonDecode(body) as List<dynamic>;
    return orders
        .map((item) => Order.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}

class OrderByIdService extends AbstractServiceHandler<int, Order> {
  final OrderByIdApi orderByIdApi;

  OrderByIdService({required this.orderByIdApi});

  // Atajo de conveniencia: delega en execute()
  Future<Order> getOrderById(int id) {
    return execute(id);
  }

  // Lógica principal: llama al API y convierte el JSON en un objeto Product
  @override
  Future<Order> doExecute(int input) async {
    final body = await orderByIdApi.execute(input);
    final json = jsonDecode(body) as Map<String, dynamic>;
    return Order.fromJson(json);
  }
}

class OrderDetailService
    extends AbstractServiceHandler<int, OrderDetailResponse> {
  final OrderDetailApi orderDetailApi;

  OrderDetailService({required this.orderDetailApi});

  // Atajo de conveniencia: delega en execute()
  Future<OrderDetailResponse> getOrderDetails(int id) {
    return execute(id);
  }

  // Lógica principal: llama al API y convierte el JSON en un objeto Product
  @override
  Future<OrderDetailResponse> doExecute(int input) async {
    final body = await orderDetailApi.execute(input);
    final json = jsonDecode(body) as Map<String, dynamic>;
    return OrderDetailResponse.fromJson(json);
  }
}

class OrdersCreateService extends AbstractServiceHandler<OrderCreate, Order> {
  final OrdersCreateApi ordersCreateApi;

  OrdersCreateService({required this.ordersCreateApi});

  // Atajo de conveniencia: delega en execute()
  Future<Order> createOrder(OrderCreate order) {
    return execute(order);
  }

  // Lógica principal: llama al API y convierte el JSON en un objeto Product
  @override
  Future<Order> doExecute(OrderCreate input) async {
    final body = await ordersCreateApi.execute(input);

    debugPrint('RESPUESTA DEL SERVIDOR: "$body"');

    final json = jsonDecode(body) as Map<String, dynamic>;

    return Order.fromJson(json);
  }
}

class OrdersUpdateService extends AbstractServiceHandler<OrderUpdate, Order> {
  final OrdersUpdateApi ordersUpdateApi;

  OrdersUpdateService({required this.ordersUpdateApi});

  // Atajo de conveniencia: delega en execute()
  Future<Order> updateOrder(OrderUpdate order) {
    return execute(order);
  }

  // Lógica principal: llama al API y convierte el JSON en un objeto Product
  @override
  Future<Order> doExecute(OrderUpdate input) async {
    final body = await ordersUpdateApi.execute(input);
    final json = jsonDecode(body) as Map<String, dynamic>;
    return Order.fromJson(json);
  }
}
