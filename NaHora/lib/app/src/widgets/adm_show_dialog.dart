// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:nahora/app/core/ui/style/custom_colors.dart';
import 'package:nahora/app/core/ui/style/fontes_letras.dart';
import 'package:nahora/app/core/ui/style/size_extension.dart';

class AdmShowDialog extends StatelessWidget {
  final String titleDialog;
  final String titleButton;
  final List<Widget>? widgets;
  final VoidCallback? onConfirma;
  final VoidCallback? onCancel;
  final Function()? onPressedClose;
  final double? width;
  const AdmShowDialog({
    super.key,
    required this.titleDialog,
    this.widgets,
    this.onConfirma,
    this.onCancel,
    required this.titleButton,
    this.onPressedClose,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: ColorsConstants.black.withOpacity(0.9),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
        side: BorderSide(color: ColorsConstants.primaryColor.withOpacity(0.3)),
      ),

      // insetPadding: EdgeInsets.all(10),
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              titleDialog,
              textAlign: TextAlign.center,
              style: context.cusotomFontes.textItalic.copyWith(
                color: ColorsConstants.primaryColor,
                fontSize: 18,
                height: 1,
              ),
            ),
          ),
          IconButton(
            onPressed: onPressedClose,
            icon: Icon(
              Icons.close,
              size: 20,
              color: ColorsConstants.primaryColor.withOpacity(0.5),
            ),
          ),
        ],
      ),
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: widgets ?? [],
      ),
      actions: <Widget>[
        Align(
          alignment: Alignment.center,
          child: SizedBox(
            width: width ?? context.percentWidth(0.4),
            child: ElevatedButton(
              style: TextButton.styleFrom(
                minimumSize: Size(60, 20),
                backgroundColor: ColorsConstants.laranja,
              ),
              onPressed: onConfirma,
              child: Text(
                titleButton,
                style: context.cusotomFontes.textBold.copyWith(
                  fontSize: 14,
                  color: ColorsConstants.primaryColor,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
