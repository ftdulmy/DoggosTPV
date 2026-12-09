import 'package:doggos_tpv/api/users.dart';
import 'package:doggos_tpv/providers/cart_provider.dart';
import 'package:doggos_tpv/services/users_service.dart';
import 'package:http/http.dart' as http;
import 'package:doggos_tpv/screens/login.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  final http.Client _httpClient = http.Client();

  late final LoginService _loginService = LoginService(
    loginApi: LoginApi(httpClient: _httpClient),
  );

  @override
  void dispose() {
    _httpClient.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => CartProvider(),
      child: MaterialApp(home: LoginScreen(loginService: _loginService)),
    );
  }
}
