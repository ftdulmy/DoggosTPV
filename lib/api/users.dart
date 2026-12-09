import 'package:doggos_tpv/base/abstract_api_handler.dart';
import 'package:doggos_tpv/models/user_response.dart';

class LoginApi extends AbstractApiHandler<UserCredentialsDto, String> {
  LoginApi({required super.httpClient});

  static const String _url = 'http://10.0.2.2:8000/users/login';

  @override
  Future<String> doExecute(UserCredentialsDto input) async {
    final uri = Uri.parse(_url).replace(
      queryParameters: input.toJson().map(
        (key, value) => MapEntry(key, value.toString()),
      ),
    );

    return await webClientGet(uri.toString());
  }
}
