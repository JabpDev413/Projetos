import 'package:flutter/material.dart';
import 'package:nahora/app/core/ui/style/size_extension.dart';

class WidgestCategoriaDialog extends StatelessWidget {
  const WidgestCategoriaDialog({super.key});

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
          ),
        ),
      ],
    );
  }
}
