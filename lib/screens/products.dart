import 'package:doggos_tpv/models/product_response.dart';
import 'package:doggos_tpv/services/products_service.dart';
import 'package:doggos_tpv/widgets/list_custom.dart';
import 'package:flutter/material.dart';

class ProductsScreen extends StatefulWidget {
  final ProductsService productsService;

  const ProductsScreen({super.key, required this.productsService});

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
  late Future<List<Product>> _productsFuture;

  @override
  void initState() {
    super.initState();
    _loadProducts();
  }

  @override
  void didUpdateWidget(covariant ProductsScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.productsService != widget.productsService) {
      _loadProducts();
    }
  }

  void _loadProducts() {
    _productsFuture = widget.productsService.getProducts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Productos')),
      body: FutureBuilder<List<Product>>(
        future: _productsFuture,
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
                    'No se pudieron cargar los productos: ${snapshot.error}',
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
            return const Center(child: Text('No hay productos disponibles'));
          }

          return ListView.builder(
            itemCount: products.length,
            itemBuilder: (context, index) {
              final product = products[index];

              return ListCustom(
                product: product,
                image: product.imageUrl,
                titleProduct: product.name,
                subtitleProduct: '${product.description} - ${product.price}',
              );
            },
          );
        },
      ),
    );
  }
}
