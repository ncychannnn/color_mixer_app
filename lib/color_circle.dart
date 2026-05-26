import 'package:flutter/material.dart';

class ColorCircle extends StatelessWidget {
  final int red;
  final int green;
  final int blue;

  const ColorCircle({
    super.key,
    required this.red,
    required this.green,
    required this.blue,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 200,
      height: 200,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Color.fromARGB(255, red, green, blue),
        border: Border.all(color: Colors.black, width: 2),
      ),
    );
  }
}