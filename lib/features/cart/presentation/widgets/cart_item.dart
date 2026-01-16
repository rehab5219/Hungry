import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry/core/constants/app_colors.dart';
import 'package:hungry/core/constants/styles.dart';
import 'package:hungry/core/widgets/custom_nav_button.dart';
import 'package:iconsax/iconsax.dart';

class CartItem extends StatelessWidget {
  const CartItem({
    super.key,
    required this.image,
    required this.text,
    required this.desc,
    this.onAdd,
    this.onMin,
    this.onRemove,
    required this.number,
  });

  final String image, text, desc;
  final Function()? onAdd;
  final Function()? onMin;
  final Function()? onRemove;
  final int number;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      elevation: 5,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.network(image, width: 100),
                Text(
                  text,
                  style: getSmallTextStyle(fontWeight: FontWeight.bold),
                ),
                Text(desc, style: getSmallTextStyle()),
              ],
            ),
            Column(
              children: [
                Row(
                  children: [
                    GestureDetector(
                      onTap: onMin,
                      child: CircleAvatar(
                        backgroundColor: AppColors.primaryColor,
                        child: Icon(Iconsax.minus, color: Colors.white),
                      ),
                    ),
                    Gap(20),
                    Text(
                      number.toString(),
                      style: getBodyTextStyle(fontSize: 20),
                    ),
                    Gap(20),
                    GestureDetector(
                      onTap: onAdd,
                      child: CircleAvatar(
                        backgroundColor: AppColors.primaryColor,
                        child: Icon(Iconsax.add, color: Colors.white),
                      ),
                    ),
                  ],
                ),
                Gap(30),
                GestureDetector(
                  onTap: onRemove,
                  child: CustomNavButton(text: "Remove", onTap: () {}),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
