import 'package:dio/dio.dart';
import 'package:ecommerce/core/keys/keys.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthInterceptor extends Interceptor {
  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    // SharedPreferences funciona no Web (LocalStorage) e no Android (XML)
    final sp = await SharedPreferences.getInstance();
    final token = sp.getString(Keys.token); // Use sua constante Keys.token

    if (token != null && token.isNotEmpty) {
      // Use atribuição simples. O addAll às vezes falha no JS/Web
      options.headers["Authorization"] = 'Bearer $token';
    }

    return handler.next(options);
  }
}
