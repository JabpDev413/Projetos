import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:nahora/app/core/ui/style/custom_colors.dart';

class CustomQrScanner extends StatefulWidget {
  const CustomQrScanner({super.key});

  @override
  State<CustomQrScanner> createState() => _CustomQrScannerState();
}

class _CustomQrScannerState extends State<CustomQrScanner> {
  final MobileScannerController controller = MobileScannerController(
    autoStart: true,
    torchEnabled: false,
    // useNewCameraSelector: true,
  );
  Barcode? _barcode;

  Widget _buildBarcode(Barcode? value) {
    if (value == null) {
      return const Text(
        'Escaneie algo!',
        overflow: TextOverflow.fade,
        style: TextStyle(color: Colors.white),
      );
    }
    return Text(
      value.displayValue ?? 'Nenhum valor de exibição.',
      overflow: TextOverflow.fade,
      style: const TextStyle(color: Colors.white),
    );
  }

  void _handleBarcode(BarcodeCapture barcodes) {
    if (mounted) {
      _barcode = barcodes.barcodes.firstOrNull;
      String codebar = _barcode?.rawValue ?? "";
      if (codebar.isNotEmpty) {
        controller.stop();
        Navigator.pop(context, codebar);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(color: ColorsConstants.primaryColor),
      ),
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          MobileScanner(controller: controller, onDetect: _handleBarcode),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              alignment: Alignment.bottomCenter,
              height: 100,
              // color: Colors.black.withOpacity(0.4), //metodo despreciado
              color: Colors.black.withAlpha(
                102,
              ), //color da tela quando a camera é aberta para o scanner
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Expanded(child: Center(child: _buildBarcode(_barcode))),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
