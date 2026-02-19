import 'package:flutter/material.dart';
import 'package:servicespro/core/ui/style/custom_colors.dart';

class LinhaTempoHistoricoServico extends StatelessWidget {
  // final ClientTimelineItem items;
  // final Color activeColor;
  // final Color inactiveColor;
  final Color? colorIcon;
  final Color? colorLinha;
  final String title;
  final String date;
  final String descricao;
  const LinhaTempoHistoricoServico({
    super.key,
    // required this.items,
    // required this.activeColor,
    // required this.inactiveColor,
    this.colorIcon,
    this.colorLinha,
    required this.title,
    required this.date,
    required this.descricao,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(15),
      child: Column(
        children:
            // List.generate(items.length, (index) {
            //   final item = items[index];
            //   final isLast = index == items.length - 1;
            [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // LINHA + BOLINHA
                  Column(
                    children: [
                      Container(
                        width: 14,
                        height: 14,
                        decoration: BoxDecoration(
                          color: colorIcon,
                          shape: BoxShape.circle,
                        ),
                      ),
                      Container(width: 2, height: 60, color: colorLinha),
                    ],
                  ),

                  const SizedBox(width: 12),

                  // TEXTO
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            title,
                            style: Theme.of(context).textTheme.titleMedium
                                ?.copyWith(fontWeight: FontWeight.w600),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            date,
                            style: Theme.of(context).textTheme.bodySmall
                                ?.copyWith(color: ColorsConstants.primaryColor),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            descricao,
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(color: Colors.grey.shade700),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ],
      ),
    );
  }
}
