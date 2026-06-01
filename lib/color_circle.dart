import 'package:flutter/material.dart';

class ColorCircle extends StatelessWidget {
  final double red;
  final double green;
  final double blue;

  const ColorCircle({
    super.key,
    required this.red,
    required this.green,
    required this.blue,
  });

  @override
  Widget build(BuildContext context) {
    final color = Color.fromRGBO(
      red.toInt(),
      green.toInt(),
      blue.toInt(),
      1.0,
    );

    return Column(
      children: [
        Container(
          width: 200,
          height: 200,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: color,
            boxShadow: [
              BoxShadow(
                color: color.withOpacity(0.5),
                blurRadius: 20,
                spreadRadius: 5,
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Text(
          'RGB(${red.toInt()}, ${green.toInt()}, ${blue.toInt()})',
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.black54,
          ),
        ),
      ],
    );
  }
}