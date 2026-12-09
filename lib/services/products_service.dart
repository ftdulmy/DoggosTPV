import 'dart:convert';

import 'package:doggos_tpv/base/abstract_service_handler.dart';
import 'package:doggos_tpv/models/product_response.dart';
import 'package:doggos_tpv/api/products.dart';

class ProductsService extends AbstractServiceHandler<void, List<Product>> {
  final ProductsApi productsApi;

  ProductsService({required this.productsApi});

  // Atajo de conveniencia: delega en execute()
  Future<List<Product>> getProducts() {
    return execute(null);
  }

  // Lógica principal: llama al API de productos y convierte la lista del JSON en objetos Product
  @override
  Future<List<Product>> doExecute(void input) async {
    final body = await productsApi.execute(null);

    final products = jsonDecode(body) as List<dynamic>;

    return products
        .map((item) => Product.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}
