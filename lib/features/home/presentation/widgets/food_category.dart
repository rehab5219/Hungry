import 'package:flutter/material.dart';
import 'package:hungry/core/constants/app_colors.dart';
import 'package:hungry/core/constants/styles.dart';

class FoodCategory extends StatefulWidget {
  FoodCategory({
    super.key,
    required this.categories,
    required this.selectedIndex,
  });

  final int selectedIndex;
  final List categories;

  @override
  State<FoodCategory> createState() => _FoodCategoryState();
}

class _FoodCategoryState extends State<FoodCategory> {
  late int selectedIndex;

  @override
  void initState() {
    super.initState();
    selectedIndex = widget.selectedIndex;
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: List.generate(widget.categories.length, (index) {
          return GestureDetector(
            onTap: () {
              setState(() {
                selectedIndex = index;
              });
            },
            child: Container(
              margin: EdgeInsets.only(right: 8),
              decoration: BoxDecoration(
                color:
                    selectedIndex == index
                        ? AppColors.primaryColor
                        : Colors.grey.shade200,
                borderRadius: BorderRadius.circular(20),
              ),
              padding: EdgeInsets.symmetric(horizontal: 27, vertical: 15),
              child: Text(
                widget.categories[index],
                style: getSmallTextStyle(
                  color:
                      selectedIndex == index
                          ? Colors.white
                          : Colors.grey.shade600,
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}
