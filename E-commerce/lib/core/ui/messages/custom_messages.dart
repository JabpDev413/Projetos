import 'package:ecommerce/core/ui/style/custom_colors.dart';
import 'package:flutter/material.dart';

mixin CustomMessages<T extends StatefulWidget> on State<T> {
  void _showSnackBar(String message, Color backgroundColor, IconData icon) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: backgroundColor,
        behavior:
            SnackBarBehavior.floating, // Flutua sobre o conteúdo (MD3 Style)
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(
            15,
          ), // Cantos arredondados que você curte
        ),
        content: Row(
          children: [
            Icon(icon, color: Colors.white),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                message,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
        duration: const Duration(seconds: 3),
      ),
    );
  }

  void showError(String message) {
    _showSnackBar(message, Colors.redAccent, Icons.error_outline);
  }

  void showInfo(String message) {
    _showSnackBar(
      message,
      CustomColors.primaryColor,
      Icons.info_outline,
    ); // Navy do nosso guia
  }

  void showSuccess(String message) {
    _showSnackBar(message, Colors.green.shade600, Icons.check_circle_outline);
  }
}
