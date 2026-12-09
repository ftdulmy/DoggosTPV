import 'package:doggos_tpv/base/abstract_api_handler.dart';
import 'package:doggos_tpv/models/order_create.dart';

class OrdersApi extends AbstractApiHandler<void, String> {
  OrdersApi({required super.httpClient});

  static const String _url = 'http://10.0.2.2:8000/sales/';

  @override
  Future<String> doExecute(void input) {
    return webClientGet(_url);
  }
}

class OrderByIdApi extends AbstractApiHandler<int, String> {
  OrderByIdApi({required super.httpClient});

  static const String _url = 'http://10.0.2.2:8000/sales';

  @override
  Future<String> doExecute(int input) async {
    // webClientGet maneja la petición GET y valida status >= 400
    return webClientGet('$_url/$input');
  }
}

class OrderDetailApi extends AbstractApiHandler<int, String> {
  OrderDetailApi({required super.httpClient});

  static const String _url = 'http://10.0.2.2:8000/sales';

  @override
  Future<String> doExecute(int input) async {
    return webClientGet('$_url/$input');
  }
}

class OrdersCreateApi extends AbstractApiHandler<OrderCreate, String> {
  OrdersCreateApi({required super.httpClient});

  static const String _url = 'http://10.0.2.2:8000/sales/';

  @override
  Future<String> doExecute(OrderCreate input) {
    return webClientPost(_url, input.toJson());
  }
}

class OrdersUpdateApi extends AbstractApiHandler<OrderUpdate, String> {
  OrdersUpdateApi({required super.httpClient});

  static const String _url = 'http://10.0.2.2:8000/sales';

  @override
  Future<String> doExecute(OrderUpdate input) {
    return webClientPut('$_url/${input.id}', input.toJson());
  }
}
