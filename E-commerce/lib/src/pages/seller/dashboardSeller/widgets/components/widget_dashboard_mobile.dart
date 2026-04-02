// ignore_for_file: deprecated_member_use

import 'package:ecommerce/core/ui/style/custom_colors.dart';
import 'package:ecommerce/core/ui/theme/theme_sistema.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class WidgetDashboardMobile extends StatefulWidget {
  const WidgetDashboardMobile({super.key});

  @override
  State<WidgetDashboardMobile> createState() => _WidgetDashboardMobileState();
}

class _WidgetDashboardMobileState extends State<WidgetDashboardMobile> {
  // BACKEND: Este valor deve ser enviado para sua API para filtrar a busca (SQL: WHERE data > ...)
  String filtroSelecionado = 'Semanal';

  // Função que abre o seletor de filtro padrão para Mobile (Bottom Sheet)
  void _abrirSeletorFiltro() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.symmetric(vertical: 20),
          color: ThemeSistema().temaSistema(context)
              ? CustomColors.backgroundColor.withOpacity(0.8)
              : CustomColors.backgroundWidgetColor.withOpacity(0.3),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: ['Semanal', '15 dias', 'Mensal'].map((opcao) {
              return ListTile(
                title: Text(
                  opcao,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: filtroSelecionado == opcao
                        ? CustomColors.primaryColor
                        : CustomColors.backgroundWidgetColor.withOpacity(0.4),
                    fontWeight: filtroSelecionado == opcao
                        ? FontWeight.bold
                        : FontWeight.normal,
                  ),
                ),
                onTap: () {
                  setState(() => filtroSelecionado = opcao);
                  Navigator.pop(context);
                  // BACKEND: dashboardController.carregarDados(filtroSelecionado);
                },
              );
            }).toList(),
          ),
        );
      },
    );
  }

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
              ActionChip(
                label: Text(filtroSelecionado),
                avatar: const Icon(Icons.filter_list, size: 16),
                onPressed: _abrirSeletorFiltro,
                backgroundColor: CustomColors.backgroundWidgetColor.withOpacity(
                  0.1,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // --- CARD DO GRÁFICO ---
          _buildCard(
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
                SizedBox(height: 260, child: _buildSalesChart()),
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
            child: Column(
              // BACKEND: Aqui você faria um .map() na sua lista vinda da Ecommerce.api
              children: [
                _buildOrderItem(
                  "#ORD-7821",
                  "Maria Silva",
                  "Pendente",
                  "R\$ 249,90",
                  Colors.grey,
                ),
                _buildOrderItem(
                  "#ORD-7820",
                  "João Santos",
                  "Enviado",
                  "R\$ 89,90",
                  Colors.purpleAccent,
                ),
                _buildOrderItem(
                  "#ORD-7819",
                  "Ana Costa",
                  "Entregue",
                  "R\$ 459,00",
                  Colors.green,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSalesChart() {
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
        ), // Mobile fica mais limpo sem as grades
        titlesData: FlTitlesData(
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              interval: 1, // Impede repetição de nomes
              getTitlesWidget: (value, meta) {
                // BACKEND: Sua API deve retornar uma lista onde 0=Seg, 1=Ter...
                const days = ['Seg', 'Ter', 'Qua', 'Qui', 'Sex', 'Sáb', 'Dom'];
                if (value < 0 || value >= days.length) return const SizedBox();
                return SideTitleWidget(
                  meta: meta,
                  child: Text(
                    days[value.toInt()],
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
          leftTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: true, reservedSize: 50),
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
            // BACKEND: spots deve ser preenchido com List<FlSpot> (x=índice, y=valor)
            spots: const [
              FlSpot(0, 1200),
              FlSpot(1, 1900),
              FlSpot(2, 1500),
              FlSpot(3, 2200),
              FlSpot(4, 2800),
              FlSpot(5, 2400),
              FlSpot(6, 3200),
            ],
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

  Widget _buildCard({required Widget child}) {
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
}
