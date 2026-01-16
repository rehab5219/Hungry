import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry/core/constants/app_colors.dart';
import 'package:hungry/core/constants/styles.dart';

class SpicySlider extends StatelessWidget {
  const SpicySlider({
    super.key,
    required this.value,
    required this.onChanged,
    required this.image,
  });
  final double value;
  final ValueChanged<double> onChanged;
  final String image;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Image.network(image, height: 112),
        Spacer(),
        Column(
          children: [
            Text(
              "Customize Your Burger\n to Your Tastes.\n Ultimate Experience",
              style: getSmallTextStyle(),
            ),
            Slider(
              min: 0,
              max: 1,
              value: value,
              onChanged: onChanged,
              inactiveColor: Colors.grey.shade300,
              activeColor: AppColors.primaryColor,
            ),
            Row(
              mainAxisSize: MainAxisSize.max,
              children: [Text("🥶"), Gap(100), Text("🌶️")],
            ),
          ],
        ),
      ],
    );
  }
}
