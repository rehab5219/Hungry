import 'package:flutter/material.dart';
import 'package:hungry/core/constants/app_colors.dart';
import 'package:hungry/core/constants/styles.dart';
import 'package:hungry/core/widgets/custom_nav_button.dart';
import 'package:hungry/core/widgets/custom_snack.dart';
import 'package:hungry/features/cart/data/cart_model/cart_repo.dart';
import 'package:hungry/features/cart/data/get_cart_model/get_cart_model.dart';
import 'package:hungry/features/cart/presentation/widgets/cart_item.dart';
import 'package:hungry/features/check_out.dart/presentation/view/check_out_view.dart';

class CartView extends StatefulWidget {
  const CartView({super.key});

  @override
  State<CartView> createState() => _CartViewState();
}

class _CartViewState extends State<CartView> {
  final int itemCount = 3;
  late List<int> quantities;
  bool isLoading = true;

  GetCartModel? cartResponse;

  CartRepo cartRepo = CartRepo();

  Future<void> getCartData() async {
  try {
    print('🟡 UI: Calling cartRepo.getCartData()');

    final response = await cartRepo.getCartData();

    print('🟢 UI: Response received');
    print('📦 UI response: $response');
    print('📦 UI response type: ${response.runtimeType}');

    if (!mounted) return;

    setState(() {
      cartResponse = response;
    });

    print('✅ UI: setState completed successfully');
  } catch (e, stack) {
    print('🔴 UI: Error while getting cart');
    print('❌ UI Error: $e');
    print('🧱 UI StackTrace: $stack');

    if (!mounted) return;

    ScaffoldMessenger.of(context)
        .showSnackBar(customSnack('Get cart failed'));
  }
}


  @override
  void initState() {
    getCartData();
    quantities = List.generate(itemCount, (_) => 1);
    super.initState();
  }

  void onAdd(int index) {
    setState(() {
      quantities[index]++;
    });
  }

  void onMin(int index) {
    setState(() {
      if (quantities[index] > 1) {
        quantities[index]--;
      }
    });
  }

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
          itemCount: itemCount,
          itemBuilder: (context, index) {
            final item = cartResponse?.data?.items?[index];
            if (item == null) {
              return Center(
                child: CircularProgressIndicator(color: AppColors.primaryColor),
              );
            }
            return Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: CartItem(
                image:
                    item.image ??
                    'http://sonic-zdi0.onrender.com/storage/toppings/tomato.png',
                text: item.name ?? "Hamburger",
                desc: "Veggie Burger",
                number: quantities[index],
                onAdd: () => onAdd(index),
                onMin: () => onMin(index),
              ),
            );
          },
        ),
      ),
      bottomSheet: Container(
        padding: const EdgeInsets.all(12),
        height: 100,
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(30),
            topRight: Radius.circular(30),
          ),
          boxShadow: [
            BoxShadow(
              spreadRadius: 2,
              blurRadius: 7,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Total", style: getSmallTextStyle()),
                  Text("\$18.19", style: getTitleTextStyle()),
                ],
              ),
              CustomNavButton(
                text: "Checkout",
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) {
                        return const CheckOutView();
                      },
                    ),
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
