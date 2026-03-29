import 'dart:io';
import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import 'package:nahora/app/core/env/env.dart';
import 'package:nahora/app/core/interceptor/interceptor.dart';

// class RestClient {
//   final Dio dio;
//   late AuthInterceptor _authInterceptor;
//   RestClient()
//     : dio = Dio(
//         BaseOptions(
//           baseUrl: Env.env["backend_base_url"] ?? "",
//           connectTimeout: const Duration(seconds: 10),
//           receiveTimeout: const Duration(seconds: 60),
//           contentType: ContentType.json.value,
//           responseType: ResponseType.json,
//         ),
//       ) {
//     _authInterceptor = AuthInterceptor();
//     dio.interceptors.addAll([
//       LogInterceptor(requestBody: true, responseBody: true),
//       _authInterceptor = AuthInterceptor(),
//     ]);
//   }

//   RestClient get auth {
//     dio.interceptors.add(_authInterceptor);
//     return this;
//   }

//   RestClient get unauth {
//     dio.interceptors.remove(_authInterceptor);
//     return this;
//   }
// }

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
