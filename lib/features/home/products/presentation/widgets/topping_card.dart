import 'package:flutter/material.dart';
import 'package:hungry/core/constants/app_colors.dart';

class ToppingCard extends StatelessWidget {
  final String name;
  final String imagePath;
  final VoidCallback onAdd;
  final Color? color;

  const ToppingCard({
    super.key,
    required this.name,
    required this.imagePath,
    required this.onAdd,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: GestureDetector(
        onTap: onAdd,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Container(
                width: 117,
                height: 95,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  color: AppColors.primaryColor,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 10,
                      offset: Offset(0, 8),
                      spreadRadius: 5,
                    ),
                  ],
                ),
              ),
            ),
            Positioned(
              top: -30,
              right: -4,
              left: -4,
              child: SizedBox(
                height: 70,
                child: Card(
                  elevation: 10,
                  color: Colors.white,
                  child: Image.network(imagePath, fit: BoxFit.contain),
                ),
              ),
            ),
            Positioned(
              right: 0,
              left: 0,
              bottom: 5,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      name,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    GestureDetector(
                      onTap: onAdd,
                      child: CircleAvatar(
                        radius: 10,
                        backgroundColor: Colors.red,
                        child: Icon(Icons.add, color: Colors.white, size: 16),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
