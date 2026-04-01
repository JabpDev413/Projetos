import 'package:ecommerce/core/ui/style/custom_colors.dart';
import 'package:elegant_notification/elegant_notification.dart';
import 'package:elegant_notification/resources/arrays.dart';
import 'package:flutter/material.dart';

mixin CustomMessages<T extends StatefulWidget> on State<T> {
  void showSuccess(String message, Alignment positionnment) {
    ElegantNotification.success(
      width: 360,
      animation: AnimationType.fromRight,
      position: positionnment,
      title: const Text(
        'Sucesso',
        style: TextStyle(
          fontWeight: FontWeight.bold,
          color: CustomColors.primaryColor,
        ),
      ),
      description: Text(
        message,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          color: CustomColors.primaryColor,
        ),
      ),
      onDismiss: () {},
    ).show(context);
  }

  void showError(String message, Alignment positionnment) {
    ElegantNotification.error(
      width: 360,
      animation: AnimationType.fromRight,
      position: positionnment,
      icon: const Icon(Icons.cancel, color: Colors.red),
      title: Text(
        'Erro',
        style: TextStyle(
          fontWeight: FontWeight.bold,
          color: CustomColors.primaryColor,
        ),
      ),
      description: Text(
        message,
        style: TextStyle(
          fontWeight: FontWeight.w400,
          color: CustomColors.primaryColor,
        ),
      ),
    ).show(context);
  }

  void showInfor(String message, Alignment positionnment) {
    ElegantNotification.info(
      width: 360,
      animation: AnimationType.fromRight,
      position: positionnment,
      title: Text(
        'Informação',
        style: TextStyle(
          fontWeight: FontWeight.bold,
          color: CustomColors.primaryColor,
        ),
      ),
      description: Text(
        message,
        style: TextStyle(
          fontWeight: FontWeight.w400,
          color: CustomColors.primaryColor,
        ),
      ),
    ).show(context);
  }
}
