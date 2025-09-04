import 'package:flutter/material.dart';

class CustomTextfield extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final String hint;
  final Color backgroundColor; // ✅ background color
  final Color textColor; // ✅ foreground (text) color
  final double width; // ✅ width
  final double height; // ✅ height
  final TextInputType keyboardType; // ✅ keyboard type

  const CustomTextfield({
    super.key,
    required this.controller,
    required this.hint,
    required this.label,
    required this.backgroundColor,
    required this.textColor,
    required this.width,
    required this.height,
    required this.keyboardType,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width, // ✅ custom width
      height: height, // ✅ custom height
      decoration: BoxDecoration(
        color: backgroundColor, // ✅ background color
        borderRadius: BorderRadius.circular(12),
      ),
      child: Center(
        child: TextField(
          controller: controller,
          keyboardType: keyboardType, // ✅ type of keyboard
          style: TextStyle(
            color: textColor, // ✅ text color
            fontSize: 16,
          ),
          decoration: InputDecoration(
            hintText: hint,
            labelText: label,
            border: InputBorder.none, // ✅ remove default border
          ),
        ),
      ),
    );
  }
}
