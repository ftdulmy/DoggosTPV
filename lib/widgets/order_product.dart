import 'package:doggos_tpv/models/product_response.dart';
import 'package:doggos_tpv/widgets/add_product.dart';
import 'package:flutter/material.dart';

class OrderProduct extends StatefulWidget {
  final Product product;
  final VoidCallback? onTap;

  const OrderProduct({super.key, this.onTap, required this.product});

  @override
  State<OrderProduct> createState() => _OrderProductState();
}

class _OrderProductState extends State<OrderProduct> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Color(0xFFE99A53), width: 1),
        borderRadius: BorderRadius.circular(6),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.product.name,
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
          ),

          Text(
            widget.product.description,
            style: const TextStyle(fontSize: 10),
          ),

          const Spacer(),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                '\$${widget.product.price.toStringAsFixed(2)}',
                style: const TextStyle(fontSize: 12),
              ),

              AddProduct(product: widget.product),
            ],
          ),
        ],
      ),
    );
  }
}
