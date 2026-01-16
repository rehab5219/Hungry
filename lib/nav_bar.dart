import 'package:flutter/material.dart';
import 'package:hungry/core/constants/app_colors.dart';
import 'package:hungry/features/auth/presentation/view/profile_view.dart';
import 'package:hungry/features/cart/presentation/view/cart_view.dart';
import 'package:hungry/features/home/presentation/view/home_view.dart';
import 'package:hungry/features/order_history/presentation/view/order_history_view.dart';
import 'package:iconsax/iconsax.dart';

class NavBar extends StatefulWidget {
  const NavBar({super.key});

  @override
  State<NavBar> createState() => _NavBarState();
}

class _NavBarState extends State<NavBar> {
  late PageController pageController;
  late List<Widget> screens;
  int currentScreen = 0;

  @override
  void initState() {
    screens = [
      const HomeView(),
      const CartView(),
      const OrderHistoryView(),
      const ProfileView(),
    ];
    pageController = PageController(initialPage: currentScreen);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        body: PageView(
          controller: pageController,
          physics: const NeverScrollableScrollPhysics(),
          children: screens,
        ),

        bottomNavigationBar: Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: AppColors.primaryColor,
            borderRadius: BorderRadius.circular(18),
          ),
          child: BottomNavigationBar(
            elevation: 0,
            backgroundColor: Colors.transparent,
            type: BottomNavigationBarType.fixed,
            selectedItemColor: Colors.white,
            unselectedItemColor: Colors.grey.shade500.withAlpha(150),
            currentIndex: currentScreen,
            onTap: (index) {
              setState(() => currentScreen = index);
              pageController.jumpToPage(index);
            },
            items: [
              BottomNavigationBarItem(
                icon: Icon(Iconsax.home_21),
                label: 'Home',
              ),
              BottomNavigationBarItem(
                icon: Icon(Iconsax.shopping_cart5),
                label: 'Cart',
              ),
              BottomNavigationBarItem(
                icon: Icon(Iconsax.menu_board5),
                label: 'Orders',
              ),
              BottomNavigationBarItem(
                icon: Icon(Iconsax.profile_circle5),
                label: 'Profile',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
