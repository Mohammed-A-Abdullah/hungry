import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:hungry/core/constants/app_colors.dart';
import 'package:hungry/features/home/widgets/custom_card_item.dart';
import 'package:hungry/features/home/widgets/custom_food_category.dart';
import 'package:hungry/features/home/widgets/custom_search_field.dart';
import 'package:hungry/features/home/widgets/custom_user_header.dart';
import 'package:hungry/features/product/view/product_details_screen.dart';
import 'package:hungry/widgets/custom_text.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List category = ['All', 'Combo', 'Classic', 'All', 'Combo', 'Classic'];
  int selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        body: CustomScrollView(
          slivers: [
            SliverAppBar(
              backgroundColor: Colors.white,
              elevation: 0,
              scrolledUnderElevation: 0,
              toolbarHeight: 165,
              pinned: true,
              flexibleSpace: Padding(
                padding: EdgeInsets.only(top: 38, left: 20, right: 20),
                child: Column(
                  children: [CustomUserHeader(), Gap(20), CustomSearchField()],
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: Column(
                  children: [
                    SingleChildScrollView(
                      child: Column(
                        children: [
                          Gap(25),
                          CustomFoodCategory(
                            selectedIndex: selectedIndex,
                            category: category,
                          ),
                          Gap(25),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SliverPadding(
              padding: EdgeInsets.symmetric(horizontal: 15),
              sliver: SliverGrid(
                delegate: SliverChildBuilderDelegate(childCount: 6, (
                  context,
                  index,
                ) {
                  return GestureDetector(
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (e) {
                            return ProductDetailsScreen();
                          },
                        ),
                      );
                    },
                    child: CustomCardItem(
                      image: 'assets/test/image.png',
                      text: 'Chessburger',
                      desc: 'wends day burger',
                      rate: '4.5',
                    ),
                  );
                }),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.71,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
