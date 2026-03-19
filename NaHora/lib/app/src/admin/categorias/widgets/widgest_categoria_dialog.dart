// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:nahora/app/core/ui/style/custom_colors.dart';
import 'package:nahora/app/core/ui/style/size_extension.dart';

class WidgestCategoriaDialog extends StatelessWidget {
  final TextEditingController nomeController;
  final String? iconeSelecionado;
  final List<Map<String, dynamic>>? iconesDisponiveis;
  final Function(String?)? onChangedIcone;
  final bool cat;
  const WidgestCategoriaDialog({
    super.key,
    required this.nomeController,
    this.iconeSelecionado,
    this.iconesDisponiveis,
    this.onChangedIcone,
    required this.cat,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: context.percentWidth(0.4),
          child: TextField(
            decoration: InputDecoration(
              labelText: "Nome",
              hintText: "Ex: Lanches",
            ),
            controller: nomeController,
            textCapitalization: TextCapitalization.words,
          ),
        ),
        const SizedBox(height: 14),
        Visibility(
          visible: cat,
          child: Row(
            children: [
              const Text(
                "Ícone:",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(width: 15),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: DropdownButton<String>(
                  value: iconeSelecionado,
                  underline: const SizedBox(), // Remove a linha feia de baixo
                  icon: const Icon(Icons.arrow_drop_down, color: Colors.grey),
                  items: iconesDisponiveis?.map((item) {
                    return DropdownMenuItem<String>(
                      value: item['nome'],
                      child: FaIcon(
                        item['icone'],
                        color: ColorsConstants.laranja,
                        size: 22,
                      ),
                    );
                  }).toList(),
                  onChanged: onChangedIcone,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
