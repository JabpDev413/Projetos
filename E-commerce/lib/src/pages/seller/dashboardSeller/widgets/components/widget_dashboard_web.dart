// ignore_for_file: deprecated_member_use

import 'package:ecommerce/core/ui/style/custom_colors.dart';
import 'package:ecommerce/core/ui/theme/theme_sistema.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class WidgetDashboard extends StatefulWidget {
  final double? width;
  const WidgetDashboard({super.key, this.width});

  @override
  State<WidgetDashboard> createState() => _WidgetDashboardState();
}

class _WidgetDashboardState extends State<WidgetDashboard> {
  // Variável que armazena o filtro atual.
  // No seu Java, use este valor para filtrar a Query SQL (ex: WHERE data > ...)
  String filtroSelecionado = 'Semanal';

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // --- CARD DO GRÁFICO DE VENDAS ---
        _buildCard(
          height: 350,
          width: widget.width ?? 815,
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
                        onChanged: (String? novoValor) {
                          // O setState é essencial para o botão de filtro funcionar e redesenhar a tela
                          if (novoValor != null) {
                            setState(() {
                              filtroSelecionado = novoValor;
                            });
                            // DICA: Chame aqui seu Controller para buscar os dados atualizados do banco
                            // Ex: dashboardController.buscarVendas(filtroSelecionado);
                          }
                        },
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
              Expanded(child: _buildSalesChart()),
            ],
          ),
        ),
        const SizedBox(height: 24),

        // --- CARD DE PEDIDOS RECENTES ---
        _buildCard(
          width: widget.width ?? 815,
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
                    onPressed: () {},
                    child: const Text(
                      "Ver todos >",
                      style: TextStyle(color: Colors.blueAccent),
                    ),
                  ),
                ],
              ),
              // DADOS DO BANCO: Lista de objetos (PedidoDTO) contendo ID, NomeCliente, Status e Valor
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
    );
  }

  Widget _buildSalesChart() {
    return LineChart(
      LineChartData(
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
        gridData: FlGridData(show: true, drawVerticalLine: false),
        titlesData: FlTitlesData(
          rightTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          topTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              interval:
                  1, // CORREÇÃO: Garante que os nomes dos dias não se repitam
              getTitlesWidget: (value, meta) {
                // DADOS DO BANCO: O eixo X deve corresponder aos índices 0-6 (Seg-Dom)
                const days = ['Seg', 'Ter', 'Qua', 'Qui', 'Sex', 'Sáb', 'Dom'];
                int index = value.toInt();
                if (index < 0 || index >= days.length) return const Text('');

                return SideTitleWidget(
                  meta: meta, // Parâmetro obrigatório da versão nova
                  child: Text(
                    days[index],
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

  Widget _buildCard({required Widget child, double? height, double? width}) {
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
}
