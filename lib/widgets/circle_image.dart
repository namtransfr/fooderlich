import 'package:flutter/material.dart';

class CircleImage extends StatelessWidget {
  final ImageProvider imageProvider;
  final double radius;
  final double borderWidth;
  final Color borderColor;

  const CircleImage({
    super.key,
    required this.imageProvider,
    this.radius = 25,
    this.borderWidth = 2,
    this.borderColor = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: borderColor,
          width: borderWidth,
        ),
      ),
      child: ClipOval(
        child: CircleAvatar(
          radius: radius,
          backgroundImage: imageProvider,
        ),
      ),
    );
  }
}
