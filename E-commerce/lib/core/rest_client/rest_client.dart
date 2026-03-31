import 'package:dio/dio.dart';
import 'package:ecommerce/core/env/env.dart';
import 'package:ecommerce/core/interceptor/interceptor.dart';

class RestClient {
  final Dio dio;
  final AuthInterceptor _authInterceptor =
      AuthInterceptor(); // Instancia uma vez

  RestClient()
    : dio = Dio(
        BaseOptions(
          baseUrl: Env.env["backend_base_url"] ?? "",
          connectTimeout: const Duration(seconds: 60),
          receiveTimeout: const Duration(seconds: 60),
          // No Web, use application/json direto
          contentType: "application/json",
          responseType: ResponseType.json,
        ),
      ) {
    dio.interceptors.add(LogInterceptor(requestBody: true, responseBody: true));
    // Não adicione o AuthInterceptor aqui se você quer controlar pelo .auth / .unauth
  }

  RestClient get auth {
    // Remove para garantir que não haverá duplicados e adiciona apenas um
    dio.interceptors.remove(_authInterceptor);
    dio.interceptors.add(_authInterceptor);
    return this;
  }

  RestClient get unauth {
    dio.interceptors.remove(_authInterceptor);
    return this;
  }
}
