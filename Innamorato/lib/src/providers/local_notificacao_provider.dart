import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class LocalNotificacaoProvider {
  static final _plugin = FlutterLocalNotificationsPlugin();
  static late GlobalKey<NavigatorState> navigatorKey;

  static Future<void> init() async {
    // 🔹 ANDROID
    const AndroidInitializationSettings androidInit =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    // 🔹 IOS
    const DarwinInitializationSettings iosInit = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );

    const WindowsInitializationSettings windows = WindowsInitializationSettings(
      appName: 'Innamorato',
      appUserModelId: 'innamorato.app',
      guid: '12345678-1234-1234-1234-123456789012',
    );

    const InitializationSettings settings = InitializationSettings(
      android: androidInit,
      iOS: iosInit,
      windows: windows,
    );

    await _plugin.initialize(
      settings,
      onDidReceiveNotificationResponse: (details) async {
        // final payload = details.payload;
        // if (payload != null) {
        //   final data = jsonDecode(payload);

        //   // final String notificacao = data['notificacao']?.toString() ?? '';
        // }
      },
    );

    if (Platform.isAndroid) {
      await _plugin
          .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin
          >()
          ?.requestNotificationsPermission();
    }

    // 🔥 iOS → mostrar notificação mesmo em foreground (opcional)
    if (Platform.isIOS) {
      await _plugin
          .resolvePlatformSpecificImplementation<
            IOSFlutterLocalNotificationsPlugin
          >()
          ?.requestPermissions(alert: true, badge: true, sound: true);
    }
  }

  static Future<void> show({
    required String title,
    required String body,
    required String payload,
  }) async {
    const androidDetails = AndroidNotificationDetails(
      'chat_channel',
      'Mensagens',
      importance: Importance.max,
      priority: Priority.high,
    );

    /// IOS
    const iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    const windowsDetails = WindowsNotificationDetails();

    const notificacaoDetails = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
      windows: windowsDetails,
    );

    await _plugin.show(
      DateTime.now().millisecondsSinceEpoch ~/ 1000,
      title,
      body,
      notificacaoDetails,
      payload: payload,
    );
  }
}
