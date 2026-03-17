import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:nahora/app/core/env/env.dart';
import 'package:nahora/app/core/ui/style/custom_colors.dart';
import 'package:nahora/app/src/client/models/notificacao_request.dart';
import 'package:nahora/app/src/provider/auth_provider.dart';
import 'package:nahora/app/src/provider/local_notificacao_provider.dart';
import 'package:overlay_support/overlay_support.dart';
import 'package:web_socket_channel/io.dart';

class WebSocketProvider extends ChangeNotifier {
  IOWebSocketChannel? _channel;

  bool _connected = false;
  final AuthProvider authProvider;
  int _notificacoesSemVisualizar = 0;

  WebSocketProvider({required this.authProvider});
  bool get conectado => false;

  Future<void> conectar() async {
    _channel = IOWebSocketChannel.connect(
      "${Env.env["backend_ws_url"] ?? ""}?token=${authProvider.token}",
      headers: {"Authorization": "Bearer ${authProvider.token}"},
    );

    _channel?.stream.asBroadcastStream().listen(
      (event) {
        log("event C");
        Map<String, dynamic> response = jsonDecode(event);
        log(response.toString());
        if (response["status"] == "connected") {
          _connected = true;
        } else {
          receberNotificacao(response);
        }
      },

      onError: (_) {
        log("event Error");
        _connected = false;
        notifyListeners();
      },

      onDone: () {
        log("event D");
        _connected = false;
        Future.delayed(const Duration(seconds: 5), conectar);
        notifyListeners();
      },
    );
  }

  void receberNotificacao(final json) async {
    // showSimpleNotification(
    //   Text(
    //     json["notificacao"],
    //     style: TextStyle(
    //       color: ColorsConstants.primaryColor,
    //       fontSize: 20,
    //       fontWeight: FontWeight.bold,
    //     ),
    //   ),
    //   background: ColorsConstants.appBarColor,
    // );
    // SystemSound.play(SystemSoundType.alert);
    _notificacoesSemVisualizar = _notificacoesSemVisualizar + 1;
    await LocalNotificacaoProvider.show(
      title: json["notificacao"],
      body: "",
      payload: "",
    );
    notifyListeners();
  }

  Future<void> sendNotificacao() async {
    if (_channel != null && _channel?.closeCode == null) {
      NotificacaoRequest request = NotificacaoRequest(
        notificacao: "Novo pedido, acesse à aba de pedidos para aceitar.",
        usuarioTo: "Admin",
      );
      _channel?.sink.add(request.toJson());
      notifyListeners();
    }
  }

  void desconectar() {
    _channel?.sink.close();
    _connected = false;
    _channel = null; // <- evita LateInitializationError depois
    notifyListeners();
  }

  int get notificacoesSemVisualizar => _notificacoesSemVisualizar;
  set notificacao(int ntf) => _notificacoesSemVisualizar = ntf;
}
