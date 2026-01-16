import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry/core/constants/assets_manager.dart';
import 'package:hungry/core/constants/styles.dart';
import 'package:hungry/core/widgets/custom_nav_button.dart';

class OrderHistoryView extends StatelessWidget {
  const OrderHistoryView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 0,
        scrolledUnderElevation: 0,
        backgroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: ListView.builder(
          padding: const EdgeInsets.only(bottom: 120, top: 10),
          itemCount: 3,
          itemBuilder: (context, index) {
            return Card(
              color: Colors.white,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 20,
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Image.asset(AssetsManager.cardImage, width: 100),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Hamburger",
                              style: getSmallTextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text("Qty : x3", style: getSmallTextStyle()),
                            Text("Price : 20\$", style: getSmallTextStyle()),
                          ],
                        ),
                      ],
                    ),
                    Gap(20),
                    CustomNavButton(
                      text: "Order Again",
                      color: Colors.grey.shade400,
                      onTap: () {},
                      width: double.infinity,
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
