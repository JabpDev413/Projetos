// ignore_for_file: deprecated_member_use

import 'dart:async';
import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:nahora/app/core/env/env.dart';
import 'package:nahora/app/core/ui/style/custom_colors.dart';
import 'package:nahora/app/src/admin/dashboard/dashboard_controller.dart';
import 'package:nahora/app/src/client/models/notificacao_request.dart';
import 'package:nahora/app/src/provider/adm_provider.dart';
import 'package:nahora/app/src/provider/local_notificacao_provider.dart';
import 'package:overlay_support/overlay_support.dart';
// 1. IMPORTAÇÃO UNIVERSAL (Remova a /io.dart)
import 'package:web_socket_channel/web_socket_channel.dart';

class WebSocketChanelProvider extends ChangeNotifier {
  // 2. USE O TIPO GENÉRICO
  WebSocketChannel? _channel;

  final _controller = StreamController<void>.broadcast();
  Stream<void> get atualizarDashboardStream => _controller.stream;

  bool _connected = false;
  final AdmProvider authProvider;
  int _notificacoesSemVisualizar = 0;

  WebSocketChanelProvider({required this.authProvider});

  // Corrigido para retornar a variável real
  bool get conectado => _connected;

  Future<void> conectar() async {
    // Evita abrir várias conexões se já estiver conectado
    if (_connected) return;

    final wsUrl =
        "${Env.env["backend_ws_url"] ?? ""}?token=${authProvider.token}";

    try {
      // 3. CONSTRUTOR UNIVERSAL
      // WebSocketChannel.connect funciona tanto em Web quanto Mobile automaticamente
      _channel = WebSocketChannel.connect(Uri.parse(wsUrl));

      _channel?.stream.asBroadcastStream().listen(
        (event) {
          log("event C");
          Map<String, dynamic> response = jsonDecode(event);

          if (response["status"] == "connected") {
            _connected = true;
            notifyListeners();
          } else {
            receberNotificacao(response);
          }
        },
        onError: (error) {
          log("event Error: $error");
          _handleDisconnection();
        },
        onDone: () {
          log("event D (Conexão fechada)");
          _handleDisconnection();
          // Tenta reconectar após 5 segundos
          Future.delayed(const Duration(seconds: 5), () {
            if (!_connected) conectar();
          });
        },
      );
    } catch (e) {
      log("Erro ao inicializar socket: $e");
      _handleDisconnection();
    }
  }

  void _handleDisconnection() {
    _connected = false;
    _channel = null;
    notifyListeners();
  }

  // void receberNotificacao(final json) async {
  //   showSimpleNotification(
  //     position: NotificationPosition.top,

  //     Text(
  //       json["notificacao"] ?? "Nova notificação",
  //       style: TextStyle(
  //         color: ColorsConstants.black.withOpacity(0.8),
  //         fontSize: 20,
  //         fontWeight: FontWeight.bold,
  //       ),
  //     ),
  //     background: ColorsConstants.promocoesColor,
  //   );

  //   // Som de alerta (Pode não funcionar em alguns navegadores sem interação prévia)
  //   SystemSound.play(SystemSoundType.alert);

  //   _notificacoesSemVisualizar++;

  //   // Notificação local de sistema
  //   await LocalNotificacaoProvider.show(
  //     title: json["notificacao"],
  //     body: "",
  //     payload: "",
  //   );
  //   _controller.add(null);

  //   notifyListeners();
  // }
  void receberNotificacao(final json) async {
    // 1. Verifique se o json não é nulo para evitar crashes
    String mensagem = json != null ? json["notificacao"] : "Nova notificação";

    showSimpleNotification(
      Text(
        mensagem,
        style: TextStyle(
          // Use Color direto se o ColorsConstants estiver dando erro no Web
          color: Colors.black.withOpacity(0.8),
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
      position: NotificationPosition.top,
      background: Colors.blue, // Teste com uma cor nativa primeiro
      duration: const Duration(seconds: 4),
    );

    // 2. O SystemSound no Web muitas vezes é bloqueado pelo navegador
    try {
      SystemSound.play(SystemSoundType.alert);
    } catch (e) {
      debugPrint("Som não suportado no navegador atual");
    }

    _notificacoesSemVisualizar++;

    // 3. Notificação Local (Verifique se o provider trata a plataforma Web)
    await LocalNotificacaoProvider.show(title: mensagem, body: "", payload: "");

    _controller.add(null);
    notifyListeners();
  }

  Future<void> sendNotificacao(
    String notificacao,
    int pedido,
    String type,
  ) async {
    // Verificação de segurança para Web
    if (_channel != null && _connected) {
      NotificacaoRequest request = NotificacaoRequest(
        notificacao: notificacao,
        pedidoId: pedido,
        type: type,
      );
      _channel?.sink.add(request.toJson());
    }
  }

  Future<void> atualizar(DashboardController controller) async {
    await controller.listarPedidos();
  }

  void desconectar() {
    _channel?.sink.close();
    _handleDisconnection();
  }

  int get notificacoesSemVisualizar => _notificacoesSemVisualizar;
  set notificacao(int ntf) {
    _notificacoesSemVisualizar = ntf;
    notifyListeners();
  }
}
