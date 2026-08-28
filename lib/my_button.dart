import 'package:flutter/material.dart';
import 'package:task5/my_texts.dart';

class MyButton extends StatelessWidget {
  final Color? color;
  final BoxBorder? border;
  final String buttonName;

  const new({
    required this.buttonName,
    required this.color,
    this.border,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: .symmetric(vertical: 15),
      alignment: .center,
      width: .infinity,
      decoration: BoxDecoration(
        shape: .rectangle,
        border: border,
        borderRadius: .circular(8),
        color: Color(0xFF4280EF),
      ),
      child: MyText(title: title, size: size, weight: weight, color: color),
    );
  }
}
