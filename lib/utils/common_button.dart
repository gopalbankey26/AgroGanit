import 'package:agro_ganit/utils/app_colors.dart';
import 'package:flutter/material.dart';

class CommonButton extends StatelessWidget {
  final String text;
  final VoidCallback onTap;
  final Color color;
  final double height;
  final double width;
  final TextStyle? textStyle;
  final BorderRadiusGeometry borderRadius;

  const CommonButton({
    super.key,
    required this.text,
    required this.onTap,
    this.color =AppColors.primary,
    this.height = 50,
    this.width = double.infinity,
    this.textStyle,
    this.borderRadius = const BorderRadius.all(Radius.circular(12)),
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: height,
        width: width,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: color,
          borderRadius: borderRadius,
        ),
        child: Text(
          text,
          style: textStyle ??
              const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
        ),
      ),
    );
  }
}
