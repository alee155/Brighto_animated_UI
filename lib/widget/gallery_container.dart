import 'package:flutter/material.dart';

class GalleryContainer extends StatelessWidget {
  final String imagePath;
  final double size;
  final double borderRadius;

  const GalleryContainer({
    super.key,
    required this.imagePath,
    this.size = 300,
    this.borderRadius = 16.0,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: size,
      width: size,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.3),
        borderRadius: BorderRadius.circular(borderRadius),
        image: DecorationImage(image: AssetImage(imagePath), fit: BoxFit.cover),
      ),
    );
  }
}
