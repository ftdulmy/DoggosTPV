import 'package:doggos_tpv/base/abstract_api_handler.dart';

class ProductsApi extends AbstractApiHandler<void, String> {
  ProductsApi({required super.httpClient});

  static const String _url = 'http://10.0.2.2:8000/products';

  @override
  Future<String> doExecute(void input) {
    // Evita que la pantalla de creación permanezca cargando indefinidamente.
    return webClientGet(_url).timeout(const Duration(seconds: 15));
  }
}

class ProductByIdApi extends AbstractApiHandler<int, String> {
  ProductByIdApi({required super.httpClient});

  static const String _url = 'http://10.0.2.2:8000/products';

  @override
  Future<String> doExecute(int input) async {
    // webClientGet maneja la petición GET y valida status >= 400
    return webClientGet('$_url/$input');
  }
}
