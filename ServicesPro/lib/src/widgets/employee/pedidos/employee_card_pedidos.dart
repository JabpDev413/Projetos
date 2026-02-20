import 'package:flutter/material.dart';
import 'package:servicespro/core/ui/style/custom_colors.dart';
import 'package:servicespro/core/ui/style/fontes_letras.dart';
import 'package:servicespro/core/ui/style/size_extension.dart';
import 'package:servicespro/core/ui/widgets/formatardata.dart';
import 'package:servicespro/src/pages/employee_pages/hisotrico/models/employee_pedidos_model.dart';
import 'package:servicespro/src/widgets/employee/pedidos/employee_bottum_finalizar.dart';

class EmployeeCardPedidos extends StatelessWidget {
  final bool isDark;
  final void Function()? onPressedFinalizar;
  final void Function()? onPressedCancelar;
  final void Function()? onPressedChat;
  final EmployeePedidosModel pedido;
  const EmployeeCardPedidos({
    super.key,
    required this.isDark,
    this.onPressedFinalizar,
    this.onPressedChat,
    required this.pedido,
    this.onPressedCancelar,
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
                      color: pedido.status == "Andamento"
                          ? ColorsConstants.azulColor.withOpacity(0.3)
                          : pedido.status == "Cancelado"
                          ? ColorsConstants.iconeErrorColor.withOpacity(0.3)
                          : ServiceColors.mudancaTransporte.withOpacity(0.3),
                    ),
                    child: Text(
                      pedido.status == "Finalizado"
                          ? "CONCLUIDO"
                          : pedido.status == "Andamento"
                          ? "ANDAMENTO"
                          : "CANCELADO",
                      style: context.cusotomFontes.bold.copyWith(
                        color: pedido.status == "Andamento"
                            ? ColorsConstants.azulColor
                            : pedido.status == "Cancelado"
                            ? ColorsConstants.iconeErrorColor
                            : ServiceColors.mudancaTransporte,
                        fontSize: 14,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 8.0, left: 8.0),
                    child: Text(
                      pedido.categoria ?? "",
                      style: context.cusotomFontes.semiBold.copyWith(
                        fontSize: 14,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 8.0, left: 8.0),
                    child: Text(
                      pedido.titulo ?? "",
                      style: context.cusotomFontes.light.copyWith(fontSize: 15),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 8.0, left: 8.0),
                    child: Text(
                      pedido.status == "Andamento"
                          ? "Aceito em: ${formatarData(pedido.data) ?? ""}"
                          : pedido.status == "Finalizado"
                          ? "Finalizado em: ${formatarData(pedido.data) ?? ""}"
                          : "Cancelado em: ${formatarData(pedido.data) ?? ""}",
                      style: context.cusotomFontes.light.copyWith(fontSize: 14),
                    ),
                  ),

                  Visibility(
                    visible:
                        pedido.status != "Finalizado" &&
                        pedido.status != "Cancelado",
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        IconButton(
                          onPressed: onPressedChat,
                          icon: Icon(
                            Icons.chat_rounded,
                            color: ColorsConstants.azulColor,
                          ),
                        ),
                        Row(
                          children: [
                            EmployeeBottumFinalizar(
                              onPressedFinalizar: onPressedCancelar,
                              label: 'Cancelar',
                              color: ServiceColors.seguranca,
                            ),
                            EmployeeBottumFinalizar(
                              onPressedFinalizar: onPressedFinalizar,
                              label: 'Finalizar',
                              color: ColorsConstants.azulColor,
                            ),
                          ],
                        ),
                      ],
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
