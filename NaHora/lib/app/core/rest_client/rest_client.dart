import 'dart:io';
import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import 'package:nahora/app/core/env/env.dart';
import 'package:nahora/app/core/interceptor/interceptor.dart';

class RestClient {
  final Dio dio;
  late AuthInterceptor _authInterceptor;
  RestClient()
    : dio = Dio(
        BaseOptions(
          baseUrl: Env.env["backend_base_url"] ?? "",
          connectTimeout: const Duration(seconds: 10),
          receiveTimeout: const Duration(seconds: 60),
          contentType: ContentType.json.value,
          responseType: ResponseType.json,
        ),
      ) {
    _authInterceptor = AuthInterceptor();
    dio.interceptors.addAll([
      LogInterceptor(requestBody: true, responseBody: true),
      _authInterceptor = AuthInterceptor(),
    ]);
  }

  RestClient get auth {
    dio.interceptors.add(_authInterceptor);
    return this;
  }

  RestClient get unauth {
    dio.interceptors.remove(_authInterceptor);
    return this;
  }
}
