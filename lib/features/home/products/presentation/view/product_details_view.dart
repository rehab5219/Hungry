import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry/core/constants/app_colors.dart';
import 'package:hungry/core/constants/styles.dart';
import 'package:hungry/core/network/api_error.dart';
import 'package:hungry/core/widgets/custom_nav_button.dart';
import 'package:hungry/core/widgets/custom_snack.dart';
import 'package:hungry/features/cart/data/cart_model/cart_model.dart';
import 'package:hungry/features/cart/data/cart_model/cart_repo.dart';
import 'package:hungry/features/home/data/models/topping_model.dart';
import 'package:hungry/features/home/data/repo/product_repo.dart';
import 'package:hungry/features/home/products/presentation/widgets/spicy_slider.dart';
import 'package:hungry/features/home/products/presentation/widgets/topping_card.dart';
import 'package:iconsax/iconsax.dart';

class ProductDetailsView extends StatefulWidget {
  const ProductDetailsView({
    super.key,
    required this.productImage,
    required this.productId,
  });
  final String productImage;
  final int productId;

  @override
  State<ProductDetailsView> createState() => _ProductDetailsViewState();
}

class _ProductDetailsViewState extends State<ProductDetailsView> {
  double value = 0.5;
  List<int> selectedToppings = [];
  List<int> selectedOptions = [];

  List<ToppingModel>? toppings;
  List<ToppingModel>? options;

  bool isLoading = false;

  ProductRepo productRepo = ProductRepo();

  Future<void> getToppings() async {
    final response = await productRepo.getToppings();
    setState(() {
      toppings = response;
    });
  }

  Future<void> getOptions() async {
    final response = await productRepo.getOptions();
    setState(() {
      options = response;
    });
  }

  CartRepo cartRepo = CartRepo();

  @override
  void initState() {
    getToppings();
    getOptions();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.white),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 3),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SpicySlider(
                image: widget.productImage,
                value: value,
                onChanged: (v) => setState(() => value = v),
              ),
              Gap(50),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  "Toppings",
                  style: getBodyTextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Gap(20),
              SingleChildScrollView(
                clipBehavior: Clip.none,
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: List.generate(toppings?.length ?? 4, (index) {
                    final topping = toppings?[index];
                    final id = topping?.id ?? 1;
                    if (topping == null) {
                      return Center(
                        child: CircularProgressIndicator(
                          color: AppColors.primaryColor,
                        ),
                      );
                    }
                    final isSelected = selectedToppings.contains(topping.id);
                    return ToppingCard(
                      color:
                          isSelected
                              ? Colors.green.withOpacity(0.2)
                              : AppColors.primaryColor.withOpacity(0.1),
                      name: topping.name ?? "Tomato",
                      imagePath:
                          topping.image ??
                          'http://sonic-zdi0.onrender.com/storage/toppings/tomato.png',
                      onAdd: () {
                        setState(() {
                          if (isSelected) {
                            selectedToppings.remove(id);
                          } else {
                            selectedToppings.add(id);
                          }
                        });
                      },
                    );
                  }),
                ),
              ),
              Gap(20),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  "Side options",
                  style: getBodyTextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Gap(20),
              SingleChildScrollView(
                clipBehavior: Clip.none,
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: List.generate(options?.length ?? 4, (index) {
                    final option = options?[index];
                    final id = option?.id ?? 1;
                    if (option == null) {
                      return Center(
                        child: CircularProgressIndicator(
                          color: AppColors.primaryColor,
                        ),
                      );
                    }
                    final isSelected = selectedOptions.contains(option.id);
                    return ToppingCard(
                      color:
                          isSelected
                              ? Colors.green.withOpacity(0.2)
                              : AppColors.primaryColor.withOpacity(0.1),
                      name: option.name ?? "Tomato",
                      imagePath:
                          option.image ??
                          'http://sonic-zdi0.onrender.com/storage/toppings/tomato.png',
                      onAdd: () {
                        setState(() {
                          if (isSelected) {
                            selectedOptions.remove(id);
                          } else {
                            selectedOptions.add(id);
                          }
                        });
                      },
                    );
                  }),
                ),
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
                widget:
                    isLoading
                        ? CircularProgressIndicator(color: Colors.white)
                        : Icon(Iconsax.shopping_cart, color: Colors.white),
                gap: 10,
                text: "Add to cart",
                onTap: () async {
                  try {
                    setState(() => isLoading = true);
                    final cartItem = CartModel(
                      productId: widget.productId,
                      quantity: 1,
                      spicy: value,
                      toppings: selectedToppings,
                      options: selectedOptions,
                    );
                    await cartRepo.addToCart(
                      CartRequestModel(items: [cartItem]),
                    );
                    setState(() => isLoading = false);
                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(customSnack("Added to cart successfully!"));
                  } catch (e) {
                    setState(() => isLoading = false);
                    throw ApiError(message: e.toString());
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
