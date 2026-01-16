import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry/core/constants/app_colors.dart';
import 'package:hungry/features/home/data/models/product_model.dart';
import 'package:hungry/features/home/data/repo/product_repo.dart';
import 'package:hungry/features/home/presentation/widgets/card_item.dart';
import 'package:hungry/features/home/presentation/widgets/food_category.dart';
import 'package:hungry/features/home/presentation/widgets/search_field.dart';
import 'package:hungry/features/home/presentation/widgets/user_header.dart';
import 'package:hungry/features/home/products/presentation/view/product_details_view.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  List<String> categories = ['All', 'Combo', 'Sliders', 'Classic'];
  int selectedIndex = 0;

  List<ProductModel>? products;

  ProductRepo productRepo = ProductRepo();

  Future<void> getProducts() async {
    final response = await productRepo.getProducts();
    setState(() {
      products = response;
    });
  }

  @override
  void initState() {
    getProducts();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        body: CustomScrollView(
          slivers: [
            SliverAppBar(
              elevation: 0,
              pinned: true,
              scrolledUnderElevation: 0,
              floating: false,
              backgroundColor: Colors.white,
              toolbarHeight: 190,
              automaticallyImplyLeading: false,
              flexibleSpace: Padding(
                padding: const EdgeInsets.only(top: 55, left: 20, right: 20),
                child: Column(children: [UserHeader(), Gap(12), SearchField()]),
              ),
            ),

            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 15,
                  vertical: 10,
                ),
                child: FoodCategory(
                  categories: categories,
                  selectedIndex: selectedIndex,
                ),
              ),
            ),
            SliverPadding(
              padding: EdgeInsets.symmetric(horizontal: 15),
              sliver: SliverGrid(
                delegate: SliverChildBuilderDelegate(childCount: products?.length, (
                  context,
                  index,
                ) {
                  final product = products?[index];
                  if (product == null) {
                    return Center(
                      child: CircularProgressIndicator(
                        color: AppColors.primaryColor,
                      ),
                    );
                  }
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder:
                              (context) => ProductDetailsView(
                                productImage:
                                    product.image ??
                                    'http://sonic-zdi0.onrender.com/storage/products/cheeseburger.jpg',
                                productId: product.id ?? 0,
                              ),
                        ),
                      );
                    },
                    child: CardItem(
                      image:
                          product.image ??
                          'http://sonic-zdi0.onrender.com/storage/products/cheeseburger.jpg',
                      text: product.name ?? '',
                      desc: product.description ?? '',
                      rate: product.rating ?? '',
                    ),
                  );
                }),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.6,
                  mainAxisSpacing: 2,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
