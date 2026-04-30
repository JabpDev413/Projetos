// ignore_for_file: deprecated_member_use

import 'package:ecommerce/core/ui/style/custom_colors.dart';
import 'package:ecommerce/core/ui/theme/theme_sistema.dart';
import 'package:ecommerce/src/dto/response/seller_recent_order_response.dart';
import 'package:ecommerce/src/dto/response/seller_sales_data_response.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class WidgetDashboardMobile extends StatelessWidget {
  final List<SellerSalesDataResponse> salesDataDto;
  final List<SellerRecentOrderResponse> recentOrderDto;
  final String filtroSelecionado;
  final void Function(String?)? onChangedFiltro;
  final void Function()? onPressedVerPedidos;
  const WidgetDashboardMobile({
    super.key,
    required this.salesDataDto,
    required this.recentOrderDto,
    required this.filtroSelecionado,
    this.onChangedFiltro,
    this.onPressedVerPedidos,
  });

  // // Função que abre o seletor de filtro padrão para Mobile (Bottom Sheet)
  // void _abrirSeletorFiltro(BuildContext context) {
  //   showModalBottomSheet(
  //     context: context,
  //     shape: const RoundedRectangleBorder(
  //       borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
  //     ),
  //     builder: (context) {
  //       return Container(
  //         padding: const EdgeInsets.symmetric(vertical: 20),
  //         color: ThemeSistema().temaSistema(context)
  //             ? CustomColors.backgroundColor.withOpacity(0.8)
  //             : CustomColors.backgroundWidgetColor.withOpacity(0.3),
  //         child: Column(
  //           mainAxisSize: MainAxisSize.min,
  //           children: ['Semanal', '15 dias', 'Mensal'].map((opcao) {
  //             return ListTile(
  //               title: Text(
  //                 opcao,
  //                 textAlign: TextAlign.center,
  //                 style: TextStyle(
  //                   color: filtroSelecionado == opcao
  //                       ? CustomColors.primaryColor
  //                       : CustomColors.backgroundWidgetColor.withOpacity(0.4),
  //                   fontWeight: filtroSelecionado == opcao
  //                       ? FontWeight.bold
  //                       : FontWeight.normal,
  //                 ),
  //               ),
  //               onTap: () {
  //                 setState(() => filtroSelecionado = opcao);
  //                 Navigator.pop(context);
  //                 // BACKEND: dashboardController.carregarDados(filtroSelecionado);
  //               },
  //             );
  //           }).toList(),
  //         ),
  //       );
  //     },
  //   );
  // }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // --- HEADER COM FILTRO ---
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Desempenho",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: !ThemeSistema().temaSistema(context)
                      ? CustomColors.backgroundWidgetColor.withOpacity(0.9)
                      : CustomColors.backgroundColor.withOpacity(0.9),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: filtroSelecionado,
                    icon: Icon(
                      Icons.keyboard_arrow_down,
                      color: ThemeSistema().temaSistema(context)
                          ? CustomColors.primaryColor
                          : CustomColors.backgroundColor,
                    ),
                    items: ['Semanal', '15 dias', 'Mensal'].map((String value) {
                      return DropdownMenuItem<String>(
                        value: value,
                        child: Text(
                          value,
                          style: TextStyle(
                            fontSize: 14,
                            color: !ThemeSistema().temaSistema(context)
                                ? CustomColors.screenColor
                                : CustomColors.primaryColor,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      );
                    }).toList(),
                    onChanged: onChangedFiltro,
                    dropdownColor: !ThemeSistema().temaSistema(context)
                        ? CustomColors.backgroundWidgetColor.withOpacity(0.9)
                        : CustomColors.backgroundColor.withOpacity(0.6),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // --- CARD DO GRÁFICO ---
          _buildCard(
            context: context,
            child: Column(
              children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Vendas Totais",
                    style: TextStyle(
                      color: ThemeSistema().temaSistema(context)
                          ? CustomColors.screenColor
                          : CustomColors.primaryColor,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                SizedBox(height: 260, child: _buildSalesChart(context)),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // --- LISTA DE PEDIDOS RECENTES ---
          const Text(
            "Pedidos Recentes",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          _buildCard(
            context: context,
            child: Column(
              // BACKEND: Aqui você faria um .map() na sua lista vinda da Ecommerce.api
              children: [
                ...recentOrderDto.map((order) {
                  return _buildOrderItem(
                    "#${order.orderNumber}",
                    order.customerName,
                    order.status,
                    "R\$ ${order.value.toStringAsFixed(2)}",
                    order.status == "PENDENTE"
                        ? Colors.grey
                        : order.status == "COMPLETADO"
                        ? Colors.green
                        : order.status == "CANCELADO"
                        ? Colors.red
                        : Colors.purpleAccent,
                    context,
                  );
                }),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSalesChart(BuildContext context) {
    List<FlSpot> spots = _getSpots();
    return LineChart(
      LineChartData(
        lineTouchData: LineTouchData(
          touchTooltipData: LineTouchTooltipData(
            // FUNDO CLARO NO TOOLTIP: Conforme solicitado para visibilidade
            getTooltipColor: (touchedSpot) =>
                ThemeSistema().temaSistema(context)
                ? CustomColors.screenColor
                : CustomColors.backgroundWidgetColor,
            getTooltipItems: (spots) => spots
                .map(
                  (spot) => LineTooltipItem(
                    'R\$ ${spot.y.toStringAsFixed(2)}', // BACKEND: Valor bruto da venda (Decimal/Double)
                    TextStyle(
                      color: ThemeSistema().temaSistema(context)
                          ? CustomColors.primaryColor
                          : CustomColors.screenColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                )
                .toList(),
          ),
        ),
        gridData: FlGridData(
          show: true,
          drawVerticalLine: false,
        ), // Mobile fica mais limpo sem as grades
        titlesData: FlTitlesData(
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              interval: 1, // Impede repetição de nomes
              reservedSize: 40,
              getTitlesWidget: (value, meta) {
                int index = value.toInt();
                if (index < 0 || index >= salesDataDto.length) {
                  return const SizedBox.shrink();
                }
                return SideTitleWidget(
                  meta: meta,
                  child: Text(
                    salesDataDto[index].day,
                    style: TextStyle(
                      fontSize: 12,
                      color: ThemeSistema().temaSistema(context)
                          ? CustomColors.backgroundColor
                          : CustomColors.primaryColor,
                    ),
                  ),
                );
              },
            ),
          ),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 40,
              // interval: 1000,
              getTitlesWidget: (value, meta) {
                return Text(
                  value.toInt().toString(),
                  style: TextStyle(fontSize: 12, color: Colors.grey),
                );
              },
            ),
          ),
          topTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          rightTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
        ),
        borderData: FlBorderData(show: false),

        lineBarsData: [
          LineChartBarData(
            spots: spots,
            isCurved: true,
            color: !ThemeSistema().temaSistema(context)
                ? CustomColors.primaryColor
                : CustomColors.screenColor,
            barWidth: 4,
            dotData: const FlDotData(show: true),
            belowBarData: BarAreaData(
              show: true,
              color: CustomColors.primaryColor.withOpacity(0.05),
            ),
          ),
        ],
      ),
    );
  }

  // --- WIDGETS DE ESTILO ---

  Widget _buildCard({required Widget child, required BuildContext context}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: ThemeSistema().temaSistema(context)
            ? CustomColors.backgroundWidgetColor.withOpacity(0.9)
            : CustomColors.backgroundColor,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: child,
    );
  }

  Widget _buildOrderItem(
    String id,
    String user,
    String status,
    String valor,
    Color color,
    BuildContext context,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                id,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: ThemeSistema().temaSistema(context)
                      ? CustomColors.backgroundColor
                      : CustomColors.primaryColor,
                ),
              ),
              Text(
                user,
                style: TextStyle(
                  color: ThemeSistema().temaSistema(context)
                      ? CustomColors.backgroundColor.withOpacity(0.6)
                      : CustomColors.primaryColor,
                  fontSize: 12,
                ),
              ),
            ],
          ),
          // BACKEND: Status deve vir como String e você mapeia a cor aqui
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              status,
              style: TextStyle(
                color: color,
                fontSize: 10,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Text(valor, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  List<FlSpot> _getSpots() {
    // Mapeamento para garantir a ordem correta no eixo X
    final dayMap = {
      'Seg': 0.0,
      'Ter': 1.0,
      'Qua': 2.0,
      'Qui': 3.0,
      'Sex': 4.0,
      'Sab': 5.0,
      'Sáb': 5.0,
      'Dom': 6.0,
    };

    // Supondo que 'widget.salesDataDto' é onde chegam os dados da API
    return salesDataDto.asMap().entries.map((entry) {
      int index = entry.key;
      var data = entry.value;

      // Se for semanal (7 dias), usamos o mapa de dias.
      // Se for mensal, usamos o próprio índice da lista como X.
      double xValue = filtroSelecionado == 'Semanal'
          ? (dayMap[data.day] ?? index.toDouble())
          : index.toDouble();

      return FlSpot(xValue, data.value);
    }).toList();
  }
}
