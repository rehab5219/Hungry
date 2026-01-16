import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry/core/constants/app_colors.dart';
import 'package:hungry/core/constants/assets_manager.dart';
import 'package:hungry/core/constants/styles.dart';
import 'package:iconsax/iconsax.dart';

class CardItem extends StatelessWidget {
  const CardItem({
    super.key,
    required this.image,
    required this.text,
    required this.desc,
    required this.rate,
  });

  final String image, text, desc, rate;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5,
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Positioned(
                  bottom: -10,
                  left: 0,
                  right: 0,
                  child: Image.asset(AssetsManager.shadow),
                ),
                Center(child: Image.network(image, width: 120, height: 120)),
              ],
            ),
            Gap(15),
            Text(text, style: getSmallTextStyle(fontWeight: FontWeight.bold)),
            Text(
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              desc,
              style: getSmallTextStyle(),
            ),
            Row(
              children: [
                Text('⭐ $rate', style: getSmallTextStyle()),
                Spacer(),
                Icon(Iconsax.heart, color: AppColors.primaryColor),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
