import 'package:flutter/material.dart';
import 'package:hungry/core/constants/app_colors.dart';
import 'package:hungry/widgets/custom_text.dart';

class CustomBotton extends StatelessWidget {
  const CustomBotton({super.key, this.onTap, required this.text});
  final Function()? onTap;
  final String text;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        alignment: Alignment.center,
        height: 55,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
        ),
        child: CustomText(
          text: text,
          fontWeight: FontWeight.bold,
          color: AppColors.primaryColor,
          size: 20,
        ),
      ),
    );
  }
}
