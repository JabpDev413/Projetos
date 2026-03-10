import 'dart:convert';
import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:nahora/app/core/ui/base/base_state.dart';
import 'package:nahora/app/core/ui/style/size_extension.dart';
import 'package:nahora/app/src/client/page/pedidos/pedidos_controller.dart';

class AcompanharPedidoPage extends StatefulWidget {
  final int pedidoId;
  const AcompanharPedidoPage({super.key, required this.pedidoId});

  @override
  State<AcompanharPedidoPage> createState() => _AcompanharPedidoPageState();
}

class _AcompanharPedidoPageState
    extends BaseState<AcompanharPedidoPage, PedidosController> {
  late GoogleMapController _controller;
  double coordLat = 0;
  double coordLlng = 0;

  // 📍 Coordenadas fictícias (São Paulo)
  // final LatLng _posicaoInicial = const LatLng(-23.55052, -46.633308);
  late LatLng _posicaoInicial;

  @override
  void onReady() async {
    super.onReady();
    await pegarLocalizacao();
    log("$coordLat - $coordLlng");
  }

  @override
  void initState() {
    super.initState();

    setState(() {
      _posicaoInicial = LatLng(coordLat, coordLlng);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Teste Mapa")),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SizedBox(
          height: context.percentHeight(1),
          width: context.percentWidth(1),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: GoogleMap(
              initialCameraPosition: CameraPosition(
                target: _posicaoInicial,
                zoom: 14,
              ),
              mapType: MapType.normal,
              markers: {
                Marker(
                  markerId: const MarkerId("teste"),
                  position: _posicaoInicial,
                  infoWindow: const InfoWindow(
                    title: "Local Fictício",
                    snippet: "Apenas para teste",
                  ),
                ),
              },
              onMapCreated: (GoogleMapController controller) {
                _controller = controller;
              },
            ),
          ),
        ),
      ),
    );
  }

  Future<void> pegarLocalizacao() async {
    try {
      // pega posição
      Position pos = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
        timeLimit: const Duration(seconds: 15),
      );

      final lat = pos.latitude;
      final lon = pos.longitude;

      // salva coordenadas
      setState(() {
        coordLat = lat;
        coordLlng = lon;
      });

      // chama API reversa
      // final dio = Dio();

      // final response = await dio.get(
      //   "https://nominatim.openstreetmap.org/reverse",
      //   queryParameters: {"format": "json", "lat": lat, "lon": lon},
      //   options: Options(
      //     headers: {
      //       "User-Agent": "app_delivery_flutter",
      //       "Accept": "application/json",
      //     },
      //   ),
      // );

      // final data = response.data;
      // final endereco = data["display_name"] ?? "Endereço não encontrado";

      // enderecoController.text = endereco;
    } catch (e) {
      debugPrint("Erro ao obter localização: $e");
    }
  }
}
