import 'package:flutter/material.dart';

class Divider extends StatelessWidget {
  final double thickness;
  final double height;
  final Color color;

  const Divider({
    this.thickness = 1.0,
    this.height = 16.0,
    this.color = Colors.grey,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Divider(
      thickness: thickness,
      height: height,
      color: color,
    );
  }
}
