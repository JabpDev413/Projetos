import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:innamorato/core/env/env.dart';
import 'package:innamorato/core/ui/style/custom_colors.dart';
import 'package:innamorato/src/providers/models/notificacao_request.dart';
import 'package:overlay_support/overlay_support.dart';
import 'package:web_socket_channel/io.dart';

class WebSocketProvider extends ChangeNotifier {
  IOWebSocketChannel? _channel;

  bool _connected = false;
  bool _notificacaoNew = false;

  bool get conectado => _connected;

  Future<bool> conectar() async {
    _channel = IOWebSocketChannel.connect(
      Env.env["backend_chat_url"] ?? "",
      headers: {"Authorization": "Bearer ADMIN"},
    );
    _channel?.stream.asBroadcastStream().listen(
      (event) {
        Map<String, dynamic> response = jsonDecode(event);
        log("connected");
        if (response["status"] == "connected") {
          _connected = true;
        } else {
          log("entrou");
          receberNotificacao(response);
        }
      },
      onError: (_) {
        _connected = false;
        notifyListeners();
      },
      onDone: () {
        _connected = false;
        Future.delayed(const Duration(seconds: 5), conectar);
        notifyListeners();
      },
    );
    return _connected;
  }

  void receberNotificacao(Map<String, dynamic> json) async {
    showSimpleNotification(
      Text(
        json["notificacao"],
        style: TextStyle(
          color: ColorsConstants.primaryColor,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
      background: ServiceColors.servicosDomesticos,
    );
    SystemSound.play(SystemSoundType.alert);
    _notificacaoNew = true;
    // await LocalNotificacaoProvider.show(
    //   title: json["notificacao"],
    //   body: "",
    //   payload: "",
    // );
    notifyListeners();
  }

  Future<bool> sendNotificacao(String mesa) async {
    if (_channel != null && _channel?.closeCode == null) {
      NotificacaoRequest requestNotificacao = NotificacaoRequest(
        notificacao: "Pedido pronto",
        usuarioTo: mesa,
      );
      _channel?.sink.add(requestNotificacao.toJson());
      notifyListeners();
      return true;
    } else {
      return false;
    }
  }

  bool get notificacaoNova => _notificacaoNew;
  set notificacaoFalse(bool notif) => _notificacaoNew = notif;
}
