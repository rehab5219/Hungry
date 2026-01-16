import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.bgColor,
    this.height,
    this.width,
    this.fgColor,
    this.borderColor,
    this.radius = 15,
    this.textStyle,
  });

  final String text;
  final Function() onPressed;
  final Color? bgColor;
  final Color? fgColor;
  final Color? borderColor;
  final double? height;
  final double? width;
  final double radius;
  final TextStyle? textStyle;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width ?? double.infinity,
      height: height ?? 50,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: bgColor ?? Colors.white,
          side:
              borderColor != null
                  ? BorderSide(color: borderColor ?? Colors.white)
                  : BorderSide.none,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radius),
          ),
          padding: EdgeInsets.symmetric(horizontal: 80),
          elevation: 7,
        ),
        child: Text(text, style: textStyle),
      ),
    );
  }
}
