// import 'dart:convert';
// import 'dart:io';

// import 'package:flutter/material.dart';
// import 'package:flutter_local_notifications/flutter_local_notifications.dart';
// import 'package:nahora/app/core/router/rotas.dart';
// import 'package:nahora/app/src/provider/auth_provider.dart';

// class LocalNotificacaoProvider {
//   static final _plugin = FlutterLocalNotificationsPlugin();
//   static late GlobalKey<NavigatorState> navigatorKey;
//   static late AuthProvider _authProvider;

//   static Future<void> init() async {
//     // 🔹 ANDROID
//     const AndroidInitializationSettings androidInit =
//         AndroidInitializationSettings('@mipmap/ic_launcher');

//     // 🔹 IOS
//     const DarwinInitializationSettings iosInit = DarwinInitializationSettings(
//       requestAlertPermission: true,
//       requestBadgePermission: true,
//       requestSoundPermission: true,
//     );

//     const InitializationSettings settings = InitializationSettings(
//       android: androidInit,
//       iOS: iosInit,
//     );

//     await _plugin.initialize(
//       settings,
//       onDidReceiveNotificationResponse: (details) async {
//         final payload = details.payload;
//         if (payload != null) {
//           final data = jsonDecode(payload);

//           final String notificacao = data['notificacao']?.toString() ?? '';
//         }
//       },
//     );

//     if (Platform.isAndroid) {
//       await _plugin
//           .resolvePlatformSpecificImplementation<
//             AndroidFlutterLocalNotificationsPlugin
//           >()
//           ?.requestNotificationsPermission();
//     }

//     // 🔥 iOS → mostrar notificação mesmo em foreground (opcional)
//     if (Platform.isIOS) {
//       await _plugin
//           .resolvePlatformSpecificImplementation<
//             IOSFlutterLocalNotificationsPlugin
//           >()
//           ?.requestPermissions(alert: true, badge: true, sound: true);
//     }
//   }

//   static Future<void> show({
//     required String title,
//     required String body,
//     required String payload,
//   }) async {
//     const androidDetails = AndroidNotificationDetails(
//       'chat_channel',
//       'Mensagens',
//       importance: Importance.max,
//       priority: Priority.high,
//     );

//     /// IOS
//     const iosDetails = DarwinNotificationDetails(
//       presentAlert: true,
//       presentBadge: true,
//       presentSound: true,
//     );

//     const notificacaoDetails = NotificationDetails(
//       android: androidDetails,
//       iOS: iosDetails,
//     );

//     await _plugin.show(
//       DateTime.now().millisecondsSinceEpoch ~/ 1000,
//       title,
//       body,
//       notificacaoDetails,
//       payload: payload,
//     );
//   }
// }

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class LocalNotificacaoProvider {
  static final _plugin = FlutterLocalNotificationsPlugin();

  static Future<void> init() async {
    // --- CONFIGURAÇÃO ANDROID ---
    const AndroidInitializationSettings androidInit =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    // --- CONFIGURAÇÃO IOS (Darwin) ---
    const DarwinInitializationSettings iosInit = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
      // Essencial para o iOS 10+: lida com notificações quando o app está aberto
      notificationCategories: [
        DarwinNotificationCategory(
          'chat_category',
          actions: <DarwinNotificationAction>[],
          options: <DarwinNotificationCategoryOption>{
            DarwinNotificationCategoryOption.allowAnnouncement,
          },
        ),
      ],
    );

    const InitializationSettings settings = InitializationSettings(
      android: androidInit,
      iOS: iosInit,
    );

    // Inicialização do Plugin
    await _plugin.initialize(
      settings: settings,
      onDidReceiveNotificationResponse: (details) async {
        if (details.payload != null && details.payload!.isNotEmpty) {
          debugPrint("Usuário clicou na notificação: ${details.payload}");
          // Aqui você pode disparar uma navegação:
          // Navigator.pushNamed(context, '/pedidos');
        }
      },
    );

    // Criar canal no Android (Boas práticas)
    if (Platform.isAndroid) {
      await _plugin
          .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin
          >()
          ?.createNotificationChannel(
            const AndroidNotificationChannel(
              'chat_channel',
              'Mensagens',
              importance: Importance.max,
            ),
          );
    }
  }

  static Future<void> show({
    required String title,
    required String body,
    required String payload,
  }) async {
    // DETALHES ANDROID
    const androidDetails = AndroidNotificationDetails(
      'chat_channel',
      'Mensagens',
      importance: Importance.max,
      priority: Priority.high,
      icon: '@mipmap/ic_launcher',
    );

    // DETALHES IOS (Darwin)
    const iosDetails = DarwinNotificationDetails(
      presentAlert: true, // Mostra o banner mesmo com app aberto
      presentBadge: true, // Atualiza o número no ícone (badge)
      presentSound: true, // Toca o som padrão
      badgeNumber: 1, // Você pode incrementar isso dinamicamente
      categoryIdentifier: 'chat_category',
    );

    const notificacaoDetails = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    await _plugin.show(
      id: DateTime.now().millisecondsSinceEpoch ~/ 1000,
      title: title,
      body: body,
      notificationDetails: notificacaoDetails,
      payload: payload,
    );
  }
}
