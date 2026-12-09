import 'package:flutter/material.dart';
import 'package:doggos_tpv/models/product_response.dart';
import 'package:doggos_tpv/models/cart_item.dart';

class CartProvider extends ChangeNotifier {
  final List<CartItem> _items = [];

  List<CartItem> get items => List.unmodifiable(_items);

  // Agregar producto
  void addProduct(Product product) {
    final index = _items.indexWhere((item) => item.product.id == product.id);

    if (index != -1) {
      _items[index].quantity++;
    } else {
      _items.add(CartItem(product: product));
    }

    notifyListeners();
  }

  // Disminuir cantidad o eliminar producto
  void removeQuantity(Product product) {
    final index = _items.indexWhere((item) => item.product.id == product.id);

    if (index == -1) return;

    if (_items[index].quantity > 1) {
      _items[index].quantity--;
    } else {
      _items.removeAt(index);
    }

    notifyListeners();
  }

  // Eliminar completamente un producto
  void removeProduct(Product product) {
    _items.removeWhere((item) => item.product.id == product.id);

    notifyListeners();
  }

  // Vaciar carrito
  void clearCart() {
    _items.clear();
    notifyListeners();
  }

  // Calcular total
  double get total {
    return _items.fold(0.0, (sum, item) => sum + item.subtotal);
  }
}
