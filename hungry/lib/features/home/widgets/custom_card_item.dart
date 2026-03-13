import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry/core/constants/app_colors.dart';
import 'package:hungry/widgets/custom_text.dart';

class CustomCardItem extends StatelessWidget {
  const CustomCardItem({
    super.key,
    required this.image,
    required this.text,
    required this.desc,
    required this.rate,
  });
  final String image, text, desc, rate;
  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(image, width: 170),
            Gap(10),
            CustomText(text: text, fontWeight: FontWeight.bold),
            CustomText(text: desc),
            Row(
              children: [
                Icon(
                  CupertinoIcons.star_fill,
                  size: 15,
                  color: Colors.amberAccent,
                ),
                Gap(5),
                CustomText(text: rate),
                Spacer(),
                Icon(CupertinoIcons.heart, color: AppColors.primaryColor),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
