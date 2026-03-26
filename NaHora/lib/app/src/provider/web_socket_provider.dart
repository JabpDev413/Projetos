// import 'dart:convert';
// import 'dart:developer';

// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:nahora/app/core/env/env.dart';
// import 'package:nahora/app/core/ui/style/custom_colors.dart';
// import 'package:nahora/app/src/client/models/notificacao_request.dart';
// import 'package:nahora/app/src/provider/auth_provider.dart';
// import 'package:nahora/app/src/provider/local_notificacao_provider.dart';
// import 'package:overlay_support/overlay_support.dart';
// import 'package:web_socket_channel/io.dart';

// class WebSocketProvider extends ChangeNotifier {
//   IOWebSocketChannel? _channel;

//   bool _connected = false;
//   final AuthProvider authProvider;
//   int _notificacoesSemVisualizar = 0;

//   WebSocketProvider({required this.authProvider});
//   bool get conectado => false;

//   Future<void> conectar() async {
//     _channel = IOWebSocketChannel.connect(
//       "${Env.env["backend_ws_url"] ?? ""}?token=${authProvider.token}",
//       headers: {"Authorization": "Bearer ${authProvider.token}"},
//     );

//     _channel?.stream.asBroadcastStream().listen(
//       (event) {
//         log("event C");
//         Map<String, dynamic> response = jsonDecode(event);
//         log(response.toString());
//         if (response["status"] == "connected") {
//           _connected = true;
//         } else {
//           receberNotificacao(response);
//         }
//       },

//       onError: (_) {
//         log("event Error");
//         _connected = false;
//         notifyListeners();
//       },

//       onDone: () {
//         log("event D");
//         _connected = false;
//         Future.delayed(const Duration(seconds: 5), conectar);
//         notifyListeners();
//       },
//     );
//   }

//   void receberNotificacao(final json) async {
//     // showSimpleNotification(
//     //   Text(
//     //     json["notificacao"],
//     //     style: TextStyle(
//     //       color: ColorsConstants.primaryColor,
//     //       fontSize: 20,
//     //       fontWeight: FontWeight.bold,
//     //     ),
//     //   ),
//     //   background: ColorsConstants.appBarColor,
//     // );
//     // SystemSound.play(SystemSoundType.alert);
//     _notificacoesSemVisualizar = _notificacoesSemVisualizar + 1;

//     await LocalNotificacaoProvider.show(
//       title: json["notificacao"],
//       body: "",
//       payload: "",
//     );
//     notifyListeners();
//   }

//   Future<void> sendNotificacao() async {
//     if (_channel != null && _channel?.closeCode == null) {
//       NotificacaoRequest request = NotificacaoRequest(
//         notificacao: "Novo pedido, acesse à aba de pedidos para aceitar.",
//         usuarioTo: "Admin",
//       );
//       _channel?.sink.add(request.toJson());
//       notifyListeners();
//     }
//   }

//   void desconectar() {
//     _channel?.sink.close();
//     _connected = false;
//     _channel = null; // <- evita LateInitializationError depois
//     notifyListeners();
//   }

//   int get notificacoesSemVisualizar => _notificacoesSemVisualizar;
//   set notificacao(int ntf) => _notificacoesSemVisualizar = ntf;
// }

import 'dart:async';
import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart'; // Adicione esta linha
import 'package:nahora/app/core/env/env.dart';
import 'package:nahora/app/src/client/models/notificacao_request.dart';
import 'package:nahora/app/src/provider/auth_provider.dart';
import 'package:nahora/app/src/provider/local_notificacao_provider.dart';
import 'package:web_socket_channel/io.dart';

class WebSocketProvider extends ChangeNotifier {
  IOWebSocketChannel? _channel;
  StreamSubscription<Position>? _gpsSubscription; // Listener do GPS

  bool _connected = false;
  bool _entregadorOnline = false; // Controle do botão Online/Offline
  bool _emRota = false;
  final AuthProvider authProvider;
  int _notificacoesSemVisualizar = 0;
  List<int> _pedidoId = [];
  String _coordenadas = "";
  bool _isFinalizado = false;

  final _controller = StreamController<void>.broadcast();
  Stream<void> get atualizarDashboardStream => _controller.stream;

  WebSocketProvider({required this.authProvider});

  bool get conectado => _connected;
  bool get entregadorOnline => _entregadorOnline;
  bool get emRota => _emRota;
  String get coordendasEntregador => _coordenadas;

  Future<void> conectar() async {
    _channel = IOWebSocketChannel.connect(
      "${Env.env["backend_ws_url"] ?? ""}?token=${authProvider.token}",
      headers: {"Authorization": "Bearer ${authProvider.token}"},
    );

    _channel?.stream.listen(
      (event) {
        log("event C");
        Map<String, dynamic> response = jsonDecode(event);
        log(response.toString());
        if (response["status"] == "connected") {
          _connected = true;
          notifyListeners();
        } else {
          receberNotificacao(response);
        }
      },
      onError: (err) {
        log("event Error: $err");
        _connected = false;
        _entregadorOnline = false;
        _pararRastreioGps(); // Para o GPS se a conexão cair
        notifyListeners();
      },
      onDone: () {
        log("event D");
        _connected = false;
        _entregadorOnline = false;
        _pararRastreioGps();
        Future.delayed(const Duration(seconds: 5), conectar);
        notifyListeners();
      },
    );
  }

  // --- LOGICA DE LOCALIZAÇÃO PARA O ENTREGADOR ---

  Future<void> alternarStatusOnline(bool status) async {
    _entregadorOnline = status;

    if (_entregadorOnline) {
      await _iniciarRastreioGps();
    } else {
      await _pararRastreioGps();
      // Avisa o Java para limpar do mapa imediatamente
      enviarMensagemParaSocket({"type": "OFFLINE"});
    }
    notifyListeners();
  }

  Future<void> alternarStatusEmRota(bool status) async {
    _emRota = status;
    if (_emRota) {
      enviarMensagemParaSocket({"type": "EMROTA"});
    } else {
      await _iniciarRastreioGps();
    }
    notifyListeners();
  }

  Future<void> _iniciarRastreioGps() async {
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    const settings = LocationSettings(
      accuracy: LocationAccuracy.high,
      distanceFilter: 50, // Envia a cada 50 metros movidos
    );

    _gpsSubscription = Geolocator.getPositionStream(locationSettings: settings)
        .listen((Position position) {
          enviarMensagemParaSocket({
            "type": "LOCATION",
            "lat": position.latitude,
            "lng": position.longitude,
          });

          log("GPS Enviado: ${position.latitude}, ${position.longitude}");
        });
  }

  Future<void> _pararRastreioGps() async {
    await _gpsSubscription?.cancel();
    _gpsSubscription = null;
    _entregadorOnline = false;
  }

  // Função auxiliar para enviar qualquer JSON para o Socket
  void enviarMensagemParaSocket(Map<String, dynamic> data) {
    if (_channel != null && _connected) {
      _channel?.sink.add(jsonEncode(data));
    }
  }

  // ----------------------------------------------

  void receberNotificacao(final json) async {
    _notificacoesSemVisualizar = _notificacoesSemVisualizar + 1;

    if (json["type"] == "LOCATION_MOTO") {
      _coordenadas = json["notificacao"];
    } else {
      await LocalNotificacaoProvider.show(
        title: json["notificacao"] ?? "Nova Notificação",
        body: "",
        payload: "",
      );
      _pedidoId = (json['idsPedidos'] as List).cast<int>();
    }

    _controller.add(null);
    notifyListeners();
  }

  Future<void> sendNotificacao() async {
    if (_channel != null && _connected) {
      NotificacaoRequest request = NotificacaoRequest(
        notificacao: "Novo pedido, acesse à aba de pedidos para aceitar.",
        usuarioTo: "Admin",
      );
      _channel?.sink.add(request.toJson());
      notifyListeners();
    }
  }

  void desconectar() {
    _pararRastreioGps();
    _channel?.sink.close();
    _connected = false;
    _channel = null;
    notifyListeners();
  }

  int get notificacoesSemVisualizar => _notificacoesSemVisualizar;
  set notificacao(int ntf) => _notificacoesSemVisualizar = ntf;

  List<int> get pedidoIde => _pedidoId;
  set pedido(List<int> p) => _pedidoId = p;

  bool get isFinalizado => _isFinalizado;
  set finalizado(bool fin) => _isFinalizado = fin;
}


