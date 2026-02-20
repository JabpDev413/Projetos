import 'package:flutter/material.dart';
import 'package:servicespro/core/ui/style/custom_colors.dart';

class EmployeeBottumFinalizar extends StatelessWidget {
  final void Function()? onPressedFinalizar;
  final String label;
  final Color? color;
  const EmployeeBottumFinalizar({
    super.key,
    this.onPressedFinalizar,
    required this.label,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      // padding: const EdgeInsets.only(top: 8.0, left: 8.0),
      child: TextButton(
        onPressed: onPressedFinalizar,

        child: Container(
          width: 100,
          height: 25,

          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            color: color,
          ),

          child: Text(
            label,
            style: TextStyle(color: ColorsConstants.primaryColor),
          ),
        ),
      ),
    );
  }
}
