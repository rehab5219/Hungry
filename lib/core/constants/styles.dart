import 'package:flutter/material.dart';
import 'package:hungry/core/constants/app_colors.dart';

TextStyle getHeadTextStyle({
  double? fontSize,
  Color? color,
  FontWeight? fontWeight,
}) {
  return TextStyle(
    color: color ?? AppColors.primaryColor,
    fontSize: fontSize ?? 30,
    fontWeight: fontWeight ?? FontWeight.w500,
  );
}

TextStyle getTitleTextStyle({
  double? fontSize,
  Color? color,
  FontWeight? fontWeight,
}) {
  return TextStyle(
    color: color ?? AppColors.primaryColor,
    fontSize: fontSize ?? 25,
    fontWeight: fontWeight ?? FontWeight.w500,
  );
}

TextStyle getBodyTextStyle({
  double? fontSize,
  Color? color,
  FontWeight? fontWeight,
}) {
  return TextStyle(
    color: color ?? AppColors.primaryColor,
    fontSize: fontSize ?? 18,
    fontWeight: fontWeight ?? FontWeight.w500,
  );
}

TextStyle getSmallTextStyle({
  double? fontSize,
  Color? color,
  FontWeight? fontWeight,
}) {
  return TextStyle(
    color: color ?? AppColors.primaryColor,
    fontSize: fontSize ?? 16,
    fontWeight: fontWeight ?? FontWeight.w500,
  );
}
