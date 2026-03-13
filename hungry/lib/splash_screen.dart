import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:hungry/core/constants/app_colors.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      body: Center(
        child: Column(
          children: [
            Gap(280),
            SvgPicture.asset('assets/logo/logo.svg'),
            Spacer(),
            Image.asset('assets/splash/image_1.png'),

          ],
        ),
      ),
    );
  }
}