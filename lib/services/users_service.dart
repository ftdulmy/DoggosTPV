import 'dart:convert';

import 'package:doggos_tpv/api/users.dart';
import 'package:doggos_tpv/base/abstract_service_handler.dart';
import 'package:doggos_tpv/models/user_response.dart';

class LoginService extends AbstractServiceHandler<UserCredentialsDto, User> {
  final LoginApi loginApi;

  LoginService({required this.loginApi});

  // Atajo de conveniencia: arma las credenciales y delega en execute()
  Future<User> login(String username, String password) {
    final credentials = UserCredentialsDto(
      username: username,
      password: password,
    );
    return execute(credentials);
  }

  // Lógica principal: llama al API de login y convierte el JSON en AuthResponseDto
  @override
  Future<User> doExecute(UserCredentialsDto input) async {
    final body = await loginApi.execute(input);
    final json = jsonDecode(body) as Map<String, dynamic>;
    return User.fromJson(json);
  }
}
