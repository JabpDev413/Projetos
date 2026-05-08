// ignore_for_file: deprecated_member_use

import 'package:ecommerce/core/ui/style/custom_colors.dart';
import 'package:ecommerce/core/ui/theme/theme_sistema.dart';
import 'package:ecommerce/src/dto/response/seller_recent_order_response.dart';
import 'package:ecommerce/src/dto/response/seller_sales_data_response.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class WidgetDashboard extends StatelessWidget {
  final double? width;
  final List<SellerSalesDataResponse> salesDataDto;
  final List<SellerRecentOrderResponse> recentOrderDto;
  final String filtroSelecionado;
  final void Function(String?)? onChangedFiltro;
  final void Function()? onPressedVerPedidos;
  const WidgetDashboard({
    super.key,
    this.width,
    required this.salesDataDto,
    required this.recentOrderDto,
    required this.filtroSelecionado,
    this.onChangedFiltro,
    this.onPressedVerPedidos,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // --- CARD DO GRÁFICO DE VENDAS ---
        _buildCard(
          context: context,
          height: 350,
          width: width ?? 815,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Vendas nos últimos 7 dias",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: ThemeSistema().temaSistema(context)
                          ? CustomColors.screenColor
                          : CustomColors.primaryColor,
                    ),
                  ),

                  // --- COMBOBOX DE FILTRO (CORRIGIDO) ---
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
                        items: ['Semanal', '15 dias', 'Mensal'].map((
                          String value,
                        ) {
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
                            ? CustomColors.backgroundWidgetColor.withOpacity(
                                0.9,
                              )
                            : CustomColors.backgroundColor.withOpacity(0.6),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 30),
              Expanded(child: _buildSalesChart(context)),
            ],
          ),
        ),
        const SizedBox(height: 24),

        // --- CARD DE PEDIDOS RECENTES ---
        _buildCard(
          context: context,
          width: width ?? 815,
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Pedidos Recentes",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: ThemeSistema().temaSistema(context)
                          ? CustomColors.screenColor
                          : CustomColors.primaryColor,
                    ),
                  ),
                  TextButton(
                    onPressed: onPressedVerPedidos,
                    child: const Text(
                      "Ver todos >",
                      style: TextStyle(color: Colors.blueAccent),
                    ),
                  ),
                ],
              ),
              // DADOS DO BANCO: Lista de objetos (PedidoDTO) contendo ID, NomeCliente, Status e Valor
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
                );
              }),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSalesChart(BuildContext context) {
    List<FlSpot> spots = _getSpots();
    return LineChart(
      LineChartData(
        // maxX: (widget.salesDataDto.length - 1).toDouble(),
        lineTouchData: LineTouchData(
          touchTooltipData: LineTouchTooltipData(
            // AJUSTE: Fundo claro para o balão de informações do gráfico
            getTooltipColor: (touchedSpot) =>
                ThemeSistema().temaSistema(context)
                ? CustomColors.screenColor
                : CustomColors.primaryColor,
            getTooltipItems: (List<LineBarSpot> touchedSpots) {
              return touchedSpots.map((spot) {
                return LineTooltipItem(
                  // DADOS DO BANCO: Valor decimal formatado como moeda (spot.y)
                  'R\$ ${spot.y.toStringAsFixed(2)}',
                  TextStyle(
                    color: !ThemeSistema().temaSistema(context)
                        ? CustomColors.screenColor
                        : CustomColors.primaryColor,
                    fontWeight: FontWeight.bold,
                  ),
                );
              }).toList();
            },
          ),
        ),
        gridData: FlGridData(
          show: true,
          drawHorizontalLine: true,
          drawVerticalLine: true,
          horizontalInterval: 50,
          verticalInterval: 1,
        ),
        titlesData: FlTitlesData(
          rightTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          topTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 40, // Dá espaço para o número não cortar
              interval:
                  100, // Ajuste esse valor conforme a média das suas vendas (ex: de 50 em 50 reais)
              getTitlesWidget: (value, meta) {
                return Text(
                  value.toInt().toString(),
                  style: TextStyle(fontSize: 12, color: Colors.grey),
                );
              },
            ),
          ),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              interval:
                  1, // CORREÇÃO: Garante que os nomes dos dias não se repitam
              reservedSize: 30,
              getTitlesWidget: (value, meta) {
                // DADOS DO BANCO: O eixo X deve corresponder aos índices 0-6 (Seg-Dom)

                int index = value.toInt();
                if (index < 0 || index >= salesDataDto.length) {
                  return const SizedBox.shrink();
                }

                // int pular = 1;
                // if (filtroSelecionado == '15 dias') pular = 3;
                // if (filtroSelecionado == 'Mensal') pular = 5;

                // if (index % pular != 0) return const SizedBox.shrink();

                return SideTitleWidget(
                  meta: meta, // Parâmetro obrigatório da versão nova
                  space: 10,
                  child: Text(
                    salesDataDto[index]
                        .day, //!--------------------------------------------------------------
                    style: TextStyle(
                      color: ThemeSistema().temaSistema(context)
                          ? CustomColors.screenColor
                          : CustomColors.primaryColor,
                      fontSize: 12,
                    ),
                  ),
                );
              },
            ),
          ),
        ),
        borderData: FlBorderData(show: false),
        lineBarsData: [
          LineChartBarData(
            // DADOS DO BANCO: Lista de FlSpot(x, y)
            // x = índice do dia (0 a 6), y = soma total de vendas do dia vinda da sua API Spring
            spots: spots,
            isCurved: true,
            color: !ThemeSistema().temaSistema(context)
                ? CustomColors.primaryColor
                : CustomColors.backgroundColor,
            barWidth: 3,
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

  // --- COMPONENTES VISUAIS AUXILIARES ---

  Widget _buildCard({
    required Widget child,
    double? height,
    double? width,
    required BuildContext context,
  }) {
    return Container(
      width: width,
      height: height,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: ThemeSistema().temaSistema(context)
            ? CustomColors.backgroundWidgetColor.withOpacity(0.9)
            : CustomColors.backgroundColor,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.grey.withOpacity(0.2)),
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
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.grey.withOpacity(0.1))),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      id,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(width: 8),
                    _buildStatusChip(status, color),
                  ],
                ),
                Text(
                  user,
                  style: const TextStyle(color: Colors.grey, fontSize: 13),
                ),
              ],
            ),
          ),
          Text(
            valor,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusChip(String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontSize: 11,
          fontWeight: FontWeight.bold,
        ),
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
