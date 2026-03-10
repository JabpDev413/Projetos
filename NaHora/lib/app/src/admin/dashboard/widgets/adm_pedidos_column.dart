import 'package:flutter/material.dart';
import 'package:nahora/app/core/ui/style/custom_colors.dart';
import 'package:nahora/app/core/ui/style/fontes_letras.dart';

class AdmPedidosColumn extends StatelessWidget {
  final String titulo;
  final Color? colorCard;
  final Color? colorIcone;
  final Widget? widget;
  final Widget? childIcone;
  final String quantidadePedidos;
  const AdmPedidosColumn({
    super.key,
    required this.titulo,
    this.colorCard,
    this.widget,
    this.childIcone,
    this.colorIcone,
    required this.quantidadePedidos,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: colorCard,
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    width: 35,
                    height: 35,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: colorIcone,
                    ),
                    child: childIcone,
                  ),
                  const SizedBox(width: 5),
                  Text(
                    titulo,
                    style: context.cusotomFontes.textBold.copyWith(
                      color: ColorsConstants.primaryColor,
                      fontSize: 18,
                    ),
                  ),
                ],
              ),
              Visibility(
                visible: quantidadePedidos.isNotEmpty,
                child: CircleAvatar(
                  radius: 13,
                  backgroundColor: ColorsConstants.black,
                  child: Text(
                    quantidadePedidos,
                    style: TextStyle(fontSize: 14),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),
          widget ?? SizedBox.fromSize(),
        ],
      ),
    );
  }
}
