import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry/core/constants/app_colors.dart';
import 'package:hungry/core/constants/assets_manager.dart';
import 'package:hungry/core/constants/styles.dart';
import 'package:hungry/core/widgets/custom_nav_button.dart';
import 'package:hungry/features/check_out.dart/presentation/widgets/order_details_widget.dart';

class CheckOutView extends StatefulWidget {
  const CheckOutView({super.key});

  @override
  State<CheckOutView> createState() => _CheckOutViewState();
}

class _CheckOutViewState extends State<CheckOutView> {
  String selectedMethod = "Cash";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.white),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Order summary",
                style: getBodyTextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Gap(20),
              OrderDetailsWidget(
                order: "16.48",
                taxes: "0.3",
                fees: "1.5",
                total: "18.19",
              ),
              Gap(80),
              Text(
                "Payment methods",
                style: getBodyTextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Gap(15),
              ListTile(
                onTap: () => setState(() => selectedMethod = "Cash"),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                tileColor: AppColors.cardColor,
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 5,
                ),
                leading: Image.asset(AssetsManager.dollarSignIcon),
                title: Text(
                  "Cash on delivery",
                  style: getBodyTextStyle(color: Colors.white),
                ),
                trailing: Radio<String>(
                  activeColor: Colors.white,
                  value: "Cash",
                  groupValue: selectedMethod,
                  onChanged: (value) => setState(() => selectedMethod = value!),
                ),
              ),
              Gap(15),
              ListTile(
                onTap: () => setState(() => selectedMethod = "Visa"),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                tileColor: Colors.blue.shade900,
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 5,
                ),
                leading: Image.asset(AssetsManager.visaIcon),
                title: Text(
                  "Debit card",
                  style: getBodyTextStyle(color: Colors.white),
                ),
                subtitle: Text(
                  "*************3243",
                  style: getBodyTextStyle(color: Colors.white),
                ),
                trailing: Radio<String>(
                  activeColor: Colors.white,
                  value: "Visa",
                  groupValue: selectedMethod,
                  onChanged: (value) => setState(() => selectedMethod = value!),
                ),
              ),
              Gap(5),
              Row(
                children: [
                  Checkbox(
                    value: true,
                    onChanged: (value) {},
                    activeColor: AppColors.checkColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(5),
                    ),
                  ),
                  Text(
                    "Save card details for future payments",
                    style: getSmallTextStyle(),
                  ),
                ],
              ),
              Gap(200),
            ],
          ),
        ),
      ),
      bottomSheet: Container(
        height: 110,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(30),
            topRight: Radius.circular(30),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.shade800,
              blurRadius: 15,
              offset: Offset(0, 0),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Total", style: getSmallTextStyle()),
                  Text("\$18.19", style: getHeadTextStyle()),
                ],
              ),
              CustomNavButton(
                text: "Pay Now",
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (context) {
                      return Dialog(
                        backgroundColor: Colors.transparent,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 160),
                          child: Container(
                            padding: EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(20),
                                topRight: Radius.circular(20),
                                bottomLeft: Radius.circular(20),
                                bottomRight: Radius.circular(20),
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.shade800,
                                  blurRadius: 15,
                                  offset: Offset(0, 0),
                                ),
                              ],
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image.asset(
                                  AssetsManager.successIcon,
                                  width: 95,
                                  color: AppColors.primaryColor,
                                ),
                                Gap(10),
                                Text(
                                  "Success !",
                                  style: getTitleTextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Gap(8),
                                Text(
                                  "Your payment was successful.\nA receipt for this purchase has \nbeen sent to your email.",
                                  style: getSmallTextStyle(
                                    color: Colors.grey.shade400,
                                  ),
                                ),
                                Gap(20),
                                CustomNavButton(
                                  width: 200,
                                  text: "Go Back",
                                  onTap: () {
                                    Navigator.pop(context);
                                  },
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
