import 'package:flutter/material.dart';
import 'package:doggos_tpv/models/order_response.dart';
import 'package:doggos_tpv/services/orders_service.dart';

class OrdersProvider extends ChangeNotifier {
  final OrdersService ordersService;

  OrdersProvider({required this.ordersService});

  List<Order> _orders = [];

  List<Order> get orders => List.unmodifiable(_orders);

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _loadError;
  String? get loadError => _loadError;

  bool _hasLoaded = false;

  Future<void> loadOrders({bool force = false}) async {
    if (_isLoading || (_hasLoaded && !force)) return;

    _isLoading = true;
    _loadError = null;
    notifyListeners();

    try {
      final fetchedOrders = await ordersService.getOrders();

      _orders = fetchedOrders.map((order) {
        return order.copyWith(status: OrderStatus.preparing);
      }).toList();

      _hasLoaded = true;
    } catch (e) {
      _loadError = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void moveOrder(
    Order order,
    OrderStatus destinationStatus,
    num? targetOrderId,
  ) {
    if (targetOrderId == order.id) return;

    final sourceIndex = _orders.indexWhere((item) => item.id == order.id);

    if (sourceIndex == -1) return;

    _orders.removeAt(sourceIndex);

    final updatedOrder = order.copyWith(status: destinationStatus);

    final destinationIndex = _orders.indexWhere(
      (item) => item.id == targetOrderId,
    );

    if (destinationIndex == -1) {
      _orders.add(updatedOrder);
    } else {
      _orders.insert(destinationIndex, updatedOrder);
    }

    notifyListeners();
  }

  void addOrder(Order order) {
    final alreadyExists = _orders.any((item) => item.id == order.id);

    if (alreadyExists) return;

    _orders.add(order.copyWith(status: OrderStatus.preparing));
    notifyListeners();
  }
}
