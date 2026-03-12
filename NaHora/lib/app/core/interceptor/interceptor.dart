import 'dart:io';

import 'package:dio/dio.dart';
import 'package:nahora/app/core/keys/keys.dart';
import 'package:shared_preferences/shared_preferences.dart';

// class AuthInterceptor extends Interceptor {
//   @override
//   void onRequest(
//     RequestOptions options,
//     RequestInterceptorHandler handler,
//   ) async {
//     final RequestOptions(:headers, :extra) = options;
//     const authHeaderKey = "Authorization";
//     headers.remove(authHeaderKey);
//     final sp = await SharedPreferences.getInstance();
//     headers.addAll({authHeaderKey: 'Bearer ${sp.getString(Keys.token)}'});
//     return handler.next(options);
//   }

//   @override
//   void onError(DioException err, ErrorInterceptorHandler handler) {
//     final DioException(requestOptions: RequestOptions(:extra), :response) = err;
//     if (extra case {'DIO_AUTH_KEY': true}) {
//       if (response != null && response.statusCode == HttpStatus.forbidden ||
//           response?.statusCode == 403) {
//         return handler.next(err);
//       }
//     }
//     return handler.next(err);
//   }

// @override
// void onError(DioException err, ErrorInterceptorHandler handler) async {
//   super.onError(err, handler);

//   if (err.response?.statusCode == 401 || err.response?.statusCode == 403) {
//     final sp = await SharedPreferences.getInstance();
//     sp.clear();
//     return handler.next(err);
//   }
//   // else {
//   //   return handler.next(err);
//   // }
// }
// }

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
