import 'package:ecommerce/core/ui/style/custom_colors.dart';
import 'package:flutter/material.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

mixin LoaderTela<T extends StatefulWidget> on State<T> {
  var _isOpen = false;

  void showLoader() {
    if (!_isOpen) {
      _isOpen = true;

      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (_) {
          return Center(
            child: Container(
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: CustomColors.primaryColor,
                borderRadius: BorderRadius.circular(12),
              ),
              child: LoadingAnimationWidget.threeArchedCircle(
                color: Colors.white,
                size: 50,
              ),
            ),
          );
        },
      );
    }
  }

  void hideLoader() {
    if (_isOpen && mounted) {
      _isOpen = false;
      Navigator.of(context, rootNavigator: true).pop();
    }
  }
}
