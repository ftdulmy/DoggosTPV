import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:doggos_tpv/providers/cart_provider.dart';
import 'package:doggos_tpv/models/product_response.dart';

class AddProduct extends StatefulWidget {
  final Product product;

  const AddProduct({super.key, required this.product});

  @override
  State<AddProduct> createState() => _AddProductState();
}

class _AddProductState extends State<AddProduct> {
  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: () {
        context.read<CartProvider>().addProduct(widget.product);

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${widget.product.name} agregado al carrito'),
            duration: const Duration(seconds: 2),
          ),
        );
      },
      icon: const Icon(Icons.add),
      color: const Color(0xFFE99A53),
    );
  }
}
