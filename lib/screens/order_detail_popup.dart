import 'package:doggos_tpv/models/order_detail_response.dart';
import 'package:flutter/material.dart';

class OrdenPopup extends StatelessWidget {
  final num numeroOrden;
  final String nombreCliente;
  final List<OrderDetailResponse> productos;

  const OrdenPopup({
    super.key,
    required this.numeroOrden,
    required this.nombreCliente,
    required this.productos,
  });

  @override
  Widget build(BuildContext context) {
    const naranja = Color(0xFFF47B32);
    const morado = Color(0xFF9747FF);

    double subtotal = productos.fold(
      0.0,
      (sum, detail) => sum + (detail.priceAtSale * detail.quantity),
    );

    double iva = subtotal * 0.16;
    double total = subtotal + iva;

    return Dialog(
      backgroundColor: Colors.white,
      elevation: 8,
      insetPadding: const EdgeInsets.symmetric(horizontal: 30),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: const BorderSide(color: morado, width: 2),
      ),
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Número de orden
            Text(
              '#$numeroOrden',
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 8),

            // Nombre del cliente
            Text(
              nombreCliente,
              style: const TextStyle(fontSize: 18, color: Colors.black),
            ),

            const SizedBox(height: 16),

            // Lista de productos
            ...productos.map((producto) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 14),
                child: Row(
                  children: [
                    // Imagen del producto
                    Container(
                      width: 60,
                      height: 60,
                      color: const Color(0xFFCAD4DA),
                      child: Image.network(
                        producto.imageUrl,
                        fit: BoxFit.cover,
                      ),
                    ),

                    const SizedBox(width: 10),

                    // Nombre del producto
                    Expanded(
                      child: Text(
                        producto.productName,
                        style: const TextStyle(
                          color: naranja,
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    // Cantidad
                    Text(
                      'x${producto.quantity}',
                      style: const TextStyle(fontSize: 14),
                    ),

                    const SizedBox(width: 10),

                    // Precio
                    Text(
                      '\$${(producto.priceAtSale * producto.quantity).toStringAsFixed(2)}',
                      style: const TextStyle(fontSize: 14),
                    ),
                  ],
                ),
              );
            }),

            const Divider(height: 8),

            // Subtotal
            _filaTotal('Subtotal', subtotal),

            const SizedBox(height: 5),

            // IVA
            _filaTotal('IVA 16%', iva),

            const SizedBox(height: 5),

            // Total
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Total:',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                Text(
                  '\$${total.toStringAsFixed(2)}',
                  style: const TextStyle(fontSize: 20),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _filaTotal(String titulo, double cantidad) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          titulo,
          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
        ),
        Text(
          '\$${cantidad.toStringAsFixed(2)}',
          style: const TextStyle(fontSize: 12),
        ),
      ],
    );
  }
}
