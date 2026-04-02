// ignore_for_file: deprecated_member_use

import 'package:ecommerce/core/ui/style/custom_colors.dart';
import 'package:ecommerce/core/ui/theme/theme_sistema.dart';
import 'package:flutter/material.dart';

class WidgetTextFieldCodigo extends StatelessWidget {
  final TextEditingController codeController;
  final Function(String)? onChanged;
  final FocusNode codeFocus;
  const WidgetTextFieldCodigo({
    super.key,
    required this.codeController,
    this.onChanged,
    required this.codeFocus,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 50,
      height: 50,
      child: TextFormField(
        decoration: InputDecoration(
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 8),
          hintStyle: TextStyle(
            color: ThemeSistema().temaSistema(context)
                ? CustomColors.screenColor
                : CustomColors.primaryColor.withOpacity(0.7),
            fontSize: 14,
          ),
          counterText: "",
        ),

        cursorHeight: 20,
        keyboardType: TextInputType.number,
        textAlign: TextAlign.center,
        maxLength: 1,
        textInputAction: TextInputAction.next,
        controller: codeController,
        onChanged: onChanged,
        focusNode: codeFocus,
      ),
    );
  }
}
