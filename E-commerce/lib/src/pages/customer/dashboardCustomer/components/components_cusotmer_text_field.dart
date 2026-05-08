import 'package:flutter/material.dart';

class ComponentsCusotmerTextField extends StatelessWidget {
  final double? width;
  final double? height;
  final void Function(String)? onChanged;
  final void Function(String)? onSubmitted;
  final EdgeInsetsGeometry? padding;
  const ComponentsCusotmerTextField({
    super.key,
    this.width,
    this.height,
    this.onChanged,
    this.onSubmitted,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      padding: padding,
      child: TextField(
        onChanged: onChanged,
        onSubmitted: onSubmitted,
        cursorHeight: 18,

        decoration: InputDecoration(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(22),
            borderSide: BorderSide(width: 0),
          ),
          prefixIcon: Icon(Icons.search),
          hintText: 'Buscar produtos...',
          contentPadding: EdgeInsets.only(left: 15),
        ),
      ),
    );
  }
}
