import 'package:flutter/material.dart';
import 'package:servicespro/core/ui/style/custom_colors.dart';
import 'package:servicespro/core/ui/style/fontes_letras.dart';
import 'package:servicespro/core/ui/style/size_extension.dart';
import 'package:servicespro/core/ui/widgets/formatardata.dart';
import 'package:servicespro/src/pages/client_pages/client_pedidos/models/client_pedidos_response.dart';
import 'package:servicespro/src/widgets/client/client_pedido/buttom_ver_detalhes.dart';
import 'package:servicespro/src/widgets/client/client_pedido/button_acompanhar_cancelar.dart';
import 'package:servicespro/src/widgets/client/client_pedido/button_acompanhar_progresso.dart';

class CardPedidos extends StatelessWidget {
  final bool isDark;
  final void Function()? onPressedAcompanhar;
  final void Function()? onPressedCancelar;
  final void Function()? onPressedAcompanharProgresso;
  final void Function()? onPressedVerDetalhes;
  final ClientPedidosResponse? pedidosAbertosResponse;
  const CardPedidos({
    super.key,
    required this.isDark,
    this.onPressedAcompanhar,
    this.onPressedCancelar,
    this.pedidosAbertosResponse,
    this.onPressedAcompanharProgresso,
    this.onPressedVerDetalhes,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: context.percentWidth(0.9),

          child: Card(
            color: isDark
                ? Theme.of(context).colorScheme.surface
                : ColorsConstants.primaryColor,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: context.percentWidth(0.9),
                    height: 25,
                    padding: EdgeInsets.only(left: 10),
                    alignment: Alignment.centerLeft,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(18),
                      color: pedidosAbertosResponse!.status == "Pendente"
                          ? ServiceColors.reformaConstrucao.withOpacity(0.3)
                          : pedidosAbertosResponse!.status == "Andamento"
                          ? ColorsConstants.azulColor.withOpacity(0.3)
                          : pedidosAbertosResponse!.status == "Finalizado" ||
                                pedidosAbertosResponse!.status == "Cancelado"
                          ? ColorsConstants.iconeErrorColor.withOpacity(0.3)
                          : ServiceColors.mudancaTransporte.withOpacity(0.3),
                    ),
                    child: Text(
                      pedidosAbertosResponse!.status ?? "",
                      style: context.cusotomFontes.bold.copyWith(
                        color: pedidosAbertosResponse!.status == "Pendente"
                            ? ServiceColors.reformaConstrucao
                            : pedidosAbertosResponse!.status == "Anadamento"
                            ? ColorsConstants.azulColor
                            : pedidosAbertosResponse!.status == "Finalizado" ||
                                  pedidosAbertosResponse!.status == "Cancelado"
                            ? ColorsConstants.iconeErrorColor
                            : ServiceColors.mudancaTransporte,
                        fontSize: 14,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 8.0, left: 8.0),
                    child: Text(
                      pedidosAbertosResponse!.categoria ?? "",
                      style: context.cusotomFontes.light.copyWith(fontSize: 14),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 8.0, left: 8.0),
                    child: Text(
                      pedidosAbertosResponse!.titulo ?? "",
                      style: context.cusotomFontes.light.copyWith(fontSize: 15),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 8.0, left: 8.0),
                    child: Text(
                      pedidosAbertosResponse!.status == "Pendente"
                          ? "Publicado: ${formatarData(pedidosAbertosResponse!.data)}"
                          : pedidosAbertosResponse!.status == "Andamento"
                          ? "Aceito: ${formatarData(pedidosAbertosResponse!.data)}"
                          : pedidosAbertosResponse!.status == "Cancelado"
                          ? "Cancelado: ${formatarData(pedidosAbertosResponse!.data)}"
                          : "Finalizado: ${formatarData(pedidosAbertosResponse!.data)}",
                      style: context.cusotomFontes.light.copyWith(fontSize: 14),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 8.0, left: 8.0),
                    child: Text(
                      pedidosAbertosResponse!.status == "Pendente"
                          ? ""
                          : pedidosAbertosResponse!.prestador ?? "",
                      style: context.cusotomFontes.bold.copyWith(
                        fontSize: 16,
                        color: pedidosAbertosResponse!.status == "Finalizado"
                            ? ServiceColors.mudancaTransporte
                            : ColorsConstants.azulColor,
                      ),
                    ),
                  ),
                  pedidosAbertosResponse!.status == "Pendente"
                      ? ButtonAcompanharCancelar(
                          onPressedAcompanhar: onPressedAcompanhar,
                          onPressedCancelar: onPressedCancelar,
                        )
                      : pedidosAbertosResponse!.status == "Andamento"
                      ? Center(
                          child: ButtonAcompanharProgresso(
                            onPressedAcompanharProgresso:
                                onPressedAcompanharProgresso,
                          ),
                        )
                      : pedidosAbertosResponse!.status == "Finalizado" ||
                            pedidosAbertosResponse!.status == "Cancelado"
                      ? SizedBox.shrink()
                      : Center(
                          child: ButtomVerDetalhes(
                            onPressedVerDetalhes: onPressedVerDetalhes,
                          ),
                        ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
