import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry/core/constants/app_colors.dart';
import 'package:hungry/core/constants/styles.dart';

class OrderDetailsWidget extends StatelessWidget {
  const OrderDetailsWidget({
    super.key,
    required this.order,
    required this.taxes,
    required this.fees,
    required this.total,
  });
  final String order, taxes, fees, total;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        checkoutWidget("Order", order, false, false),
        Gap(10),
        checkoutWidget("Taxes", taxes, false, false),
        Gap(10),
        checkoutWidget("Delivery fees", fees, false, false),
        Divider(),
        Gap(10),
        checkoutWidget("Total:", total, true, false),
        Gap(10),
        checkoutWidget("Estimated delivery time:", "15 - 30 mins", true, true),
      ],
    );
  }
}

Widget checkoutWidget(title, price, isBold, isSmall) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Text(
        title,
        style: getSmallTextStyle(
          color: isBold ? AppColors.primaryColor : Colors.grey.shade500,
          fontWeight: isBold ? FontWeight.bold : FontWeight.w500,
          fontSize: isSmall ? 12 : 15,
        ),
      ),
      Gap(10),
      Text(
        "$price \$",
        style: getSmallTextStyle(
          color: isBold ? AppColors.primaryColor : Colors.grey.shade500,
          fontWeight: isBold ? FontWeight.bold : FontWeight.w500,
          fontSize: isSmall ? 12 : 15,
        ),
      ),
    ],
  );
}
