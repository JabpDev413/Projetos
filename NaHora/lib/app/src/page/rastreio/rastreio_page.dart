// ignore_for_file: use_build_context_synchronously, deprecated_member_use

import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';
import 'package:nahora/app/core/ui/base/base_state.dart';
import 'package:nahora/app/core/ui/style/custom_colors.dart';
import 'package:nahora/app/core/ui/style/custom_icons.dart';
import 'package:nahora/app/core/ui/style/size_extension.dart';
import 'package:nahora/app/src/entregador/pages/home/entregador_controller.dart';
import 'package:nahora/app/src/entregador/pages/home/models/entregador_pedido_finalizar.dart';
import 'package:nahora/app/src/entregador/pages/home/models/entregador_pedido_response.dart';
import 'package:nahora/app/src/provider/auth_provider.dart';
import 'package:nahora/app/src/provider/web_socket_provider.dart';
import 'package:nahora/app/src/widgets/adm_show_dialog.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

class RastreioPage extends StatefulWidget {
  final List<EntregadorPedidoResponse> listaPedidos;

  const RastreioPage({super.key, required this.listaPedidos});

  @override
  State<RastreioPage> createState() => _RastreioPageState();
}

class _RastreioPageState extends BaseState<RastreioPage, EntregadorController> {
  final Completer<GoogleMapController> _mapController = Completer();
  final Set<Marker> _markers = {};
  StreamSubscription<Position>? _gpsSubscription;

  late EntregadorPedidoResponse _pedidoAtual;
  bool _isCliente = false;

  final String _estiloDark = '''
[
  { "elementType": "geometry", "stylers": [ { "color": "#242f3e" } ] },
  { "elementType": "labels.text.stroke", "stylers": [ { "color": "#242f3e" } ] },
  { "elementType": "labels.text.fill", "stylers": [ { "color": "#746855" } ] },
  { "featureType": "administrative.locality", "elementType": "labels.text.fill", "stylers": [ { "color": "#d59563" } ] },
  { "featureType": "poi", "elementType": "labels.text.fill", "stylers": [ { "color": "#d59563" } ] },
  { "featureType": "poi.park", "elementType": "geometry", "stylers": [ { "color": "#263c3f" } ] },
  { "featureType": "poi.park", "elementType": "labels.text.fill", "stylers": [ { "color": "#6b9a76" } ] },
  { "featureType": "road", "elementType": "geometry", "stylers": [ { "color": "#38414e" } ] },
  { "featureType": "road", "elementType": "geometry.stroke", "stylers": [ { "color": "#212a37" } ] },
  { "featureType": "road", "elementType": "labels.text.fill", "stylers": [ { "color": "#9ca5b3" } ] },
  { "featureType": "road.highway", "elementType": "geometry", "stylers": [ { "color": "#746855" } ] },
  { "featureType": "road.highway", "elementType": "geometry.stroke", "stylers": [ { "color": "#1f2835" } ] },
  { "featureType": "road.highway", "elementType": "labels.text.fill", "stylers": [ { "color": "#f3d19c" } ] },
  { "featureType": "transit", "elementType": "geometry", "stylers": [ { "color": "#2f3948" } ] },
  { "featureType": "transit.station", "elementType": "labels.text.fill", "stylers": [ { "color": "#d59563" } ] },
  { "featureType": "water", "elementType": "geometry", "stylers": [ { "color": "#17263c" } ] },
  { "featureType": "water", "elementType": "labels.text.fill", "stylers": [ { "color": "#515c6d" } ] },
  { "featureType": "water", "elementType": "labels.text.stroke", "stylers": [ { "color": "#17263c" } ] }
]
''';

  final codigoController = TextEditingController();
  BitmapDescriptor? iconeMoto;

  @override
  void initState() {
    super.initState();
    // Verifica se é cliente ou entregador via Provider
    final auth = Provider.of<AuthProvider>(context, listen: false);
    _isCliente = auth.usuarioLogado == "CLIENTE";

    _configurarProximoDestino();
    _carregarIcones();

    if (!_isCliente) {
      _iniciarRastreioGps();
    }
  }

  // --- LÓGICA DE COORDENADAS (SOLUÇÃO DO SEU ERRO) ---

  LatLng _parseCoordenadas(String coord) {
    try {
      // Se a string for "-27.1042 , -52.6125"
      if (coord.contains(',')) {
        final partes = coord.split(',');
        return LatLng(
          double.parse(partes[0].trim()),
          double.parse(partes[1].trim()),
        );
      }
      // Caso venha apenas um número (latitude)
      return LatLng(double.parse(coord.trim()), 0.0);
    } catch (e) {
      log("Erro ao converter coordenadas: $coord -> $e");
      return const LatLng(0, 0);
    }
  }

  void _configurarProximoDestino() {
    if (widget.listaPedidos.isNotEmpty) {
      setState(() {
        _pedidoAtual = widget.listaPedidos.first;

        // Resolve a coordenada do destino
        final destinoPos = _parseCoordenadas(_pedidoAtual.coordenadas ?? "");

        _markers.clear();
        _markers.add(
          Marker(
            markerId: MarkerId("destino_${_pedidoAtual.id}"),
            position: destinoPos,

            icon: BitmapDescriptor.defaultMarkerWithHue(
              BitmapDescriptor.hueGreen,
            ),

            infoWindow: InfoWindow(
              title: "Entrega para: ${_pedidoAtual.cliente}",
              snippet: "Endereço: ${_pedidoAtual.endereco}",
            ),
          ),
        );
      });
      _animarCameraPara(_parseCoordenadas(_pedidoAtual.coordenadas ?? ""));
    } else {
      Navigator.pop(context);
    }
  }

  // --- GPS E SOCKET ---

  Future<void> _iniciarRastreioGps() async {
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    const settings = LocationSettings(
      accuracy: LocationAccuracy.high,
      distanceFilter: 10,
    );

    _gpsSubscription = Geolocator.getPositionStream(locationSettings: settings)
        .listen((pos) {
          final novaPos = LatLng(pos.latitude, pos.longitude);

          _moverMarcadorEntregador(novaPos);

          // Envia via Socket (Ajuste para seu método de envio)
          _enviarMensagemParaSocket({
            "type": "LOCATION_UPDATE",
            "pedidoId": _pedidoAtual.id,
            "lat": pos.latitude,
            "lng": pos.longitude,
          });
        });
  }

  void _moverMarcadorEntregador(LatLng posicao) {
    setState(() {
      _markers.removeWhere((m) => m.markerId.value == 'entregador');
      _markers.add(
        Marker(
          markerId: const MarkerId('Eu'),
          position: posicao,
          infoWindow: InfoWindow(title: "Eu"),
          icon:
              iconeMoto ??
              BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue),
        ),
      );
    });
  }

  void _carregarIcones() async {
    iconeMoto = await BitmapDescriptor.fromAssetImage(
      const ImageConfiguration(size: Size(150, 150)),
      CustomIcons.entregador,
    );
    setState(() {}); // Atualiza para mostrar o ícone carregado
  }

  void _enviarMensagemParaSocket(Map<String, dynamic> data) {
    Provider.of<WebSocketProvider>(
      context,
      listen: false,
    ).enviarMensagemParaSocket(data);
    log(
      "Enviando localização do motorista em rota para Socket: ${data['lat']}, ${data['lng']}",
    );
  }

  Future<void> _animarCameraPara(LatLng pos) async {
    if (pos.latitude == 0) return;
    final controller = await _mapController.future;
    controller.animateCamera(CameraUpdate.newLatLngZoom(pos, 15));
  }

  // --- INTERFACE ---

  @override
  void dispose() {
    _gpsSubscription?.cancel();
    codigoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Próxima Entrega"),
        elevation: 0,
        backgroundColor: ColorsConstants.black,
      ),
      body: Stack(
        children: [
          GoogleMap(
            initialCameraPosition: const CameraPosition(
              target: LatLng(-27.10, -52.61),
              zoom: 14,
            ),
            markers: _markers,
            onMapCreated: (controller) {
              _mapController.complete(controller);

              controller.setMapStyle(_estiloDark);
            },
            myLocationEnabled: false,
            zoomControlsEnabled: false,
          ),

          Positioned(
            bottom: 20,
            left: 15,
            right: 15,
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: ColorsConstants.black,
                borderRadius: BorderRadius.circular(15),
                boxShadow: const [
                  BoxShadow(color: Colors.black26, blurRadius: 10),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: CircleAvatar(
                      backgroundColor: ColorsConstants.laranja.withOpacity(0.2),
                      child: Icon(
                        Icons.person,
                        color: ColorsConstants.laranja,
                        textDirection: TextDirection.rtl,
                      ),
                    ),
                    title: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          _pedidoAtual.cliente ?? "",
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        InkWell(
                          onTap: () {
                            _iniciarNavegacaoExterna();
                          },
                          child: Row(
                            children: [
                              Container(
                                padding: EdgeInsets.all(5),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  color: ColorsConstants.laranja.withOpacity(
                                    0.2,
                                  ),
                                ),

                                child: Text(
                                  "Começar rota",
                                  style: TextStyle(
                                    color: ColorsConstants.laranja,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 3),
                              CircleAvatar(
                                backgroundColor: ColorsConstants.laranja
                                    .withOpacity(0.2),
                                child: IconButton(
                                  onPressed: () {
                                    _iniciarNavegacaoExterna();
                                  },
                                  icon: Icon(
                                    Icons.near_me_rounded,
                                    color: ColorsConstants.laranja,
                                    textDirection: TextDirection.rtl,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    subtitle: Text(_pedidoAtual.endereco ?? ""),
                  ),

                  if (!_isCliente)
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: ColorsConstants.laranja,
                        ),
                        onPressed: () async {
                          await entregarPedido(_pedidoAtual);
                        },
                        child: const Text(
                          "CONFIRMAR ENTREGA",
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> entregarPedido(EntregadorPedidoResponse pedido) async {
    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, asyncSnapshot) {
            return AdmShowDialog(
              titleDialog: "Confirmar entrega",
              titleButton: "Confirmar código",
              widgets: [
                TextField(
                  controller: codigoController,
                  keyboardType: TextInputType.number,
                ),
              ],
              onConfirma: () async {
                log("${_pedidoAtual.id}");
                if (codigoController.text.isNotEmpty) {
                  EntregadorPedidoFinalizar pedido = EntregadorPedidoFinalizar(
                    idPedido: _pedidoAtual.id ?? 0,
                    codigo: int.tryParse(codigoController.text) ?? 0,
                  );
                  await controller.entregarPedido(pedido);
                  asyncSnapshot(() {
                    widget.listaPedidos.removeAt(0);
                    _configurarProximoDestino();
                  });
                  Navigator.pop(context);
                } else {
                  showInfo("Peça o código para o Usuário");
                  return;
                }
              },
              width: context.percentWidth(0.6),
              onPressedClose: () {
                Navigator.pop(context);
              },
            );
          },
        );
      },
    );
  }

  void _iniciarNavegacaoExterna() async {
    try {
      // 1. Pega a string exata do log: '-27.1042 , -52.6125'
      String raw = _pedidoAtual.coordenadas.toString().trim();
      debugPrint("Processando coordenadas: $raw");

      double lat, lng;

      // 2. Divide pela vírgula
      if (raw.contains(",")) {
        var partes = raw.split(",");
        // O trim() é essencial para tirar os espaços em volta dos números
        lat = double.parse(partes[0].trim());
        lng = double.parse(partes[1].trim());
      } else {
        // Caso os campos já estejam separados no seu objeto Pedido
        lat = double.parse(
          _pedidoAtual.coordenadas.toString().replaceAll(',', '.'),
        );
        lng = double.parse(
          _pedidoAtual.coordenadas.toString().replaceAll(',', '.'),
        );
      }

      // 3. Monta a URI de navegação para o Google Maps
      // O formato 'google.navigation:q=lat,lng' é o padrão oficial
      final Uri uri = Uri.parse("google.navigation:q=$lat,$lng&mode=d");

      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalNonBrowserApplication);
      } else {
        // Se não tiver o app, abre no navegador (aqui usa HTTPS)
        final Uri webUri = Uri.parse(
          "https://www.google.com/maps/search/?api=1&query=$lat,$lng",
        );
        await launchUrl(webUri, mode: LaunchMode.externalApplication);
      }
    } catch (e) {
      debugPrint("Erro final de conversão: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Não foi possível carregar a rota para este endereço."),
        ),
      );
    }
  }
}
