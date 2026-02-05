import 'package:dio/dio.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:servicespro/core/rest_client/rest_client.dart';

class FirebaseNotificationService {
  final FirebaseMessaging _messaging = FirebaseMessaging.instance;
  final RestClient restClient = RestClient();

  /// Chamar APENAS após login
  Future<void> init() async {
    await _requestPermission();
    await _sendTokenToBackend();
    _listenTokenRefresh();
  }

  Future<void> _requestPermission() async {
    await _messaging.requestPermission(alert: true, badge: true, sound: true);
  }

  Future<void> _sendTokenToBackend() async {
    final token = await _messaging.getToken();

    if (token == null || token.isEmpty) return;

    try {
      await restClient.auth.post('/messages/firebase', data: {'token': token});
    } on DioException catch (_) {
      // ❌ nunca trava o app por causa disso
    }
  }

  void _listenTokenRefresh() {
    _messaging.onTokenRefresh.listen((token) async {
      try {
        await restClient.auth.post(
          '/messages/firebase',
          data: {'token': token},
        );
      } catch (_) {}
    });
  }
}
