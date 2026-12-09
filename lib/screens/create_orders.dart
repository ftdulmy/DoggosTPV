import 'package:doggos_tpv/models/order_create.dart';
import 'package:doggos_tpv/models/order_detail_create.dart';
import 'package:doggos_tpv/models/product_response.dart';
import 'package:doggos_tpv/providers/cart_provider.dart';
import 'package:doggos_tpv/providers/orders_provider.dart';
import 'package:doggos_tpv/services/orders_service.dart';
import 'package:doggos_tpv/services/products_service.dart';
import 'package:doggos_tpv/widgets/order_product.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CreateOrdersScreen extends StatefulWidget {
  final OrdersCreateService ordersCreateService;
  final ProductsService productsService;

  const CreateOrdersScreen({
    super.key,
    required this.ordersCreateService,
    required this.productsService,
  });

  @override
  State<CreateOrdersScreen> createState() => _CreateOrdersScreenState();
}

class _CreateOrdersScreenState extends State<CreateOrdersScreen> {
  final TextEditingController _customerNameController = TextEditingController();

  late Future<List<Product>> productsFuture;

  final Color orange = const Color(0xFFFF781F);
  final Color borderOrange = const Color(0xFFE99A53);

  @override
  void initState() {
    super.initState();
    _loadProducts();
  }

  @override
  void didUpdateWidget(covariant CreateOrdersScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.productsService != widget.productsService) {
      _loadProducts();
    }
  }

  void _loadProducts() {
    productsFuture = widget.productsService.getProducts();
  }

  @override
  void dispose() {
    _customerNameController.dispose();
    super.dispose();
  }

  Future<void> _createOrder() async {
    final cart = context.read<CartProvider>();

    if (cart.items.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Agrega al menos un producto a la orden')),
      );
      return;
    }

    if (_customerNameController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Ingresa el nombre del cliente')),
      );
      return;
    }

    final order = OrderCreate(
      date: DateTime.now(),
      idFoodCart: 1,
      clientName: _customerNameController.text.trim(),
      orderDetails: cart.items.map((item) {
        return OrderDetailCreate(
          quantity: item.quantity,
          priceAtSale: item.product.price,
          idProduct: item.product.id,
        );
      }).toList(),
    );

    try {
      final createdOrder = await widget.ordersCreateService.createOrder(order);
      context.read<OrdersProvider>().addOrder(createdOrder);
      cart.clearCart();
      _customerNameController.clear();

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Orden #${createdOrder.id} creada correctamente'),
        ),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Error al crear la orden: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            children: [
              // INFORMACIÓN Y RESUMEN DE LA ORDEN
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: borderOrange, width: 1),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextField(
                      controller: _customerNameController,
                      decoration: const InputDecoration(
                        labelText: 'Nombre del cliente',
                        border: OutlineInputBorder(),
                      ),
                    ),

                    const SizedBox(height: 12),

                    const Text(
                      'Productos de la orden',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    // CARRITO COMPARTIDO
                    Consumer<CartProvider>(
                      builder: (context, cart, child) {
                        return Column(
                          children: [
                            SizedBox(
                              height: 140,
                              child: cart.items.isEmpty
                                  ? const Center(
                                      child: Text(
                                        'Aún no hay productos agregados',
                                      ),
                                    )
                                  : ListView.builder(
                                      itemCount: cart.items.length,
                                      itemBuilder: (context, index) {
                                        final item = cart.items[index];

                                        return ListTile(
                                          dense: true,
                                          contentPadding: EdgeInsets.zero,
                                          title: Text(item.product.name),
                                          subtitle: Text(
                                            'Cantidad: ${item.quantity}',
                                          ),
                                          trailing: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              IconButton(
                                                icon: const Icon(Icons.remove),
                                                onPressed: () {
                                                  cart.removeQuantity(
                                                    item.product,
                                                  );
                                                },
                                              ),
                                              Text(
                                                '\$${item.subtotal.toStringAsFixed(2)}',
                                              ),
                                              IconButton(
                                                icon: const Icon(Icons.delete),
                                                onPressed: () {
                                                  cart.removeProduct(
                                                    item.product,
                                                  );
                                                },
                                              ),
                                            ],
                                          ),
                                        );
                                      },
                                    ),
                            ),

                            const Divider(),

                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text(
                                  'Total:',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  '\$${cart.total.toStringAsFixed(2)}',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: orange,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        );
                      },
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 15),

              // CATÁLOGO DE PRODUCTOS
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(color: borderOrange, width: 1),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: FutureBuilder<List<Product>>(
                    future: productsFuture,
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Center(child: CircularProgressIndicator());
                      }

                      if (snapshot.hasError) {
                        return Center(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'Error al cargar productos: ${snapshot.error}',
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: 8),
                              ElevatedButton(
                                onPressed: () {
                                  setState(_loadProducts);
                                },
                                child: const Text('Reintentar'),
                              ),
                            ],
                          ),
                        );
                      }

                      final products = snapshot.data ?? [];

                      if (products.isEmpty) {
                        return const Center(
                          child: Text('No hay productos disponibles'),
                        );
                      }

                      return GridView.builder(
                        padding: const EdgeInsets.fromLTRB(7, 0, 7, 5),
                        itemCount: products.length,
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              crossAxisSpacing: 6,
                              mainAxisSpacing: 6,
                              childAspectRatio: 1.65,
                            ),
                        itemBuilder: (context, index) {
                          final product = products[index];

                          return OrderProduct(
                            product: product,
                            onTap: () {
                              context.read<CartProvider>().addProduct(product);
                            },
                          );
                        },
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(height: 10),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _createOrder,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: orange,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                  ),
                  child: const Text(
                    'Crear orden',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
