import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hungry/core/constants/app_colors.dart';
import 'package:hungry/widgets/custom_text.dart';

class CustomFoodCategory extends StatefulWidget {
  const CustomFoodCategory({
    super.key,
    required this.selectedIndex,
    required this.category,
  });
  final int selectedIndex;
  final List category;
  @override
  State<CustomFoodCategory> createState() => _CustomFoodCategoryState();
}

class _CustomFoodCategoryState extends State<CustomFoodCategory> {
  late int selectedIndex;
  @override
  void initState() {
    selectedIndex = widget.selectedIndex;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: List.generate(widget.category.length, (index) {
          return GestureDetector(
            onTap: () {
              setState(() {
                selectedIndex = index;
              });
            },
            child: Container(
              margin: EdgeInsets.only(right: 13),
              decoration: BoxDecoration(
                color: widget.selectedIndex == index
                    ? AppColors.primaryColor
                    : Color(0xfff3f4f6),
                borderRadius: BorderRadius.circular(20),
              ),
              padding: EdgeInsets.symmetric(horizontal: 27, vertical: 15),
              child: CustomText(
                text: widget.category[index],
                fontWeight: FontWeight.w600,
                color: widget.selectedIndex == index
                    ? Colors.white
                    : Colors.grey.shade600,
              ),
            ),
          );
        }),
      ),
    );
  }
}
