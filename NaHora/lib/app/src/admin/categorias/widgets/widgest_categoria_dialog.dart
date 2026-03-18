// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:nahora/app/core/ui/style/size_extension.dart';

class WidgestCategoriaDialog extends StatelessWidget {
  final TextEditingController nomeController;
  const WidgestCategoriaDialog({super.key, required this.nomeController});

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
      ],
    );
  }
}
