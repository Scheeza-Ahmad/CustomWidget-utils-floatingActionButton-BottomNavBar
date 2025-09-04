import 'package:flutter/material.dart';
//Function ki jagah voidcallback use karna is a good practice
class CustomButton extends StatelessWidget {
  final VoidCallback customTap;
  final double height;
  final double width;
  final Color color;
  final String text;
  const CustomButton({
    super.key,
    required this.customTap,
    this.height = 50,
    this.width = 200,
    this.color = Colors.blueGrey,
    this.text='Sign in',
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: customTap,
      child: Container(
        width: width,
        height: height,
        color: color,
        child: Center(child: Text(text)),
      ),
    );
  }
}
