import 'package:flutter/material.dart';

class MyText extends StatelessWidget {
  final String title;
  final double size;
  final FontWeight? weight;
  final Color? color;
  const new({
    required this.title,
    required this.size,
    required this.weight,
    required this.color,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: TextStyle(
        fontSize: size,
        color: color,
        fontWeight: weight,
        fontFamily: 'PlusJakartaSans',
      ),
    );
  }
}
