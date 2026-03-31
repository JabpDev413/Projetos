import 'package:flutter/material.dart';

class CustomElevatedButton extends StatelessWidget {
  final String titleButton;
  final double? width;
  final double? height;
  final void Function()? onPressed;
  const CustomElevatedButton({
    super.key,
    required this.titleButton,
    this.width,
    this.height,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: ElevatedButton(
        onPressed: onPressed,

        child: Text(
          titleButton,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
        ),
      ),
    );
  }
}
