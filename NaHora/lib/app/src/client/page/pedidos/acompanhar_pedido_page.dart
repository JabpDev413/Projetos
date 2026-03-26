// ignore_for_file: deprecated_member_use

import 'dart:async';
import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:nahora/app/core/ui/style/custom_colors.dart';
import 'package:nahora/app/core/ui/style/custom_icons.dart';
import 'package:nahora/app/src/client/page/pedidos/models/pedidos_model.dart';
import 'package:nahora/app/src/provider/auth_provider.dart';
import 'package:nahora/app/src/provider/web_socket_provider.dart';
import 'package:provider/provider.dart';
// Importe seu provider e model aqui
// import 'package:nahora/app/src/providers/websocket_provider.dart';

class AcompanharPedidoPage extends StatefulWidget {
  final PedidosModel pedido; // O objeto do pedido que vem da API

  const AcompanharPedidoPage({super.key, required this.pedido});

  @override
  State<AcompanharPedidoPage> createState() => _AcompanharPedidoPageState();
}

class _AcompanharPedidoPageState extends State<AcompanharPedidoPage> {
  final Completer<GoogleMapController> _mapController = Completer();

  // Coordenadas iniciais do cliente (convertendo aquela string com vírgula)
  late LatLng _posicaoCliente;

  @override
  void initState() {
    super.initState();
    _posicaoCliente = _parseCoordinates(
      Provider.of<AuthProvider>(
            context,
            listen: false,
          ).usuarioModel.coordenadas ??
          "",
    );
    _carregarIcones();
  }

  // Função auxiliar para limpar a string "-27.1042 , -52.6125"
  LatLng _parseCoordinates(String raw) {
    try {
      var partes = raw.split(",");
      return LatLng(
        double.parse(partes[0].trim()),
        double.parse(partes[1].trim()),
      );
    } catch (e) {
      return const LatLng(0, 0); // Fallback de segurança
    }
  }

  Future<void> _animarCamera(LatLng novaPos) async {
    final GoogleMapController controller = await _mapController.future;
    controller.animateCamera(CameraUpdate.newLatLng(novaPos));
  }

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

  BitmapDescriptor? iconeMoto;

  @override
  Widget build(BuildContext context) {
    // Escutando o Socket em tempo real
    final socketProvider = Provider.of<WebSocketProvider>(context);
    final String coordenadasRaw = socketProvider.coordendasEntregador;

    // Se chegar coordenada nova, processamos. Se não, a moto inicia no cliente ou loja.
    LatLng posicaoMoto = (coordenadasRaw.isNotEmpty)
        ? _parseCoordinates(coordenadasRaw)
        : LatLng(-27.1042, -52.6025);

    // Sempre que a posição da moto mudar, a câmera segue
    if (coordenadasRaw.isNotEmpty) {
      _animarCamera(posicaoMoto);
    }

    return Scaffold(
      appBar: AppBar(
        title: Text("Acompanhar entrega"),
        elevation: 0,
        backgroundColor: ColorsConstants.black,
      ),
      body: Stack(
        children: [
          // 1. O MAPA
          GoogleMap(
            initialCameraPosition: CameraPosition(
              target: _posicaoCliente,
              zoom: 14,
            ),
            onMapCreated: (controller) {
              _mapController.complete(controller);
              controller.setMapStyle(_estiloDark);
            },
            myLocationButtonEnabled: false,
            zoomControlsEnabled: false,
            markers: {
              // Marcador do Cliente (Vermelho)
              Marker(
                markerId: const MarkerId("cliente"),
                position: _posicaoCliente,
                infoWindow: const InfoWindow(title: "Meu Endereço"),
              ),
              // Marcador da Moto (Azul #246BFD)
              Marker(
                markerId: const MarkerId("moto"),
                position: posicaoMoto,
                icon:
                    iconeMoto ??
                    BitmapDescriptor.defaultMarkerWithHue(
                      BitmapDescriptor.hueBlue,
                    ),
                infoWindow: const InfoWindow(title: "Entregador nahora"),
              ),
            },
          ),

          // 3. CARD INFORMATIVO (Design Material 3)
          Positioned(
            bottom: 30,
            left: 15,
            right: 15,
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: ColorsConstants.black,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: Colors.white.withOpacity(0.3),
                    blurRadius: 10,
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: ColorsConstants.laranja.withOpacity(0.1),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.motorcycle,
                          color: ColorsConstants.laranja,
                        ),
                      ),
                      const SizedBox(width: 15),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              "Pedido em trânsito",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                              ),
                            ),
                            Text(
                              "Acompanhe o entregador em tempo real",
                              style: TextStyle(
                                color: ColorsConstants.focusColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const Divider(height: 30),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Pedido #${widget.pedido.pedidoNumero}",
                        style: const TextStyle(fontWeight: FontWeight.w500),
                      ),
                      Text(
                        "Previsão: ${widget.pedido.tempoEstimado} min ",
                        style: TextStyle(
                          color: ColorsConstants.laranja,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _carregarIcones() async {
    iconeMoto = await BitmapDescriptor.fromAssetImage(
      const ImageConfiguration(size: Size(150, 150)),
      CustomIcons.entregador,
    );
    setState(() {}); // Atualiza para mostrar o ícone carregado
  }
}
