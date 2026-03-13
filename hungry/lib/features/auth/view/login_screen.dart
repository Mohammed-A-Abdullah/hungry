import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:hungry/core/constants/app_colors.dart';
import 'package:hungry/features/auth/widgets/custom_botton.dart';
import 'package:hungry/widgets/custom_text.dart';
import 'package:hungry/widgets/custom_text_field.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final TextEditingController emailController = TextEditingController();
    final TextEditingController passwordController = TextEditingController();
    final GlobalKey<FormState> formKey = GlobalKey<FormState>();
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: AppColors.primaryColor,
        body: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Form(
              key: formKey,
              child: Column(
                children: [
                  Gap(100),
                  SvgPicture.asset('assets/logo/logo.svg'),
                  Gap(10),

                  CustomText(
                    text: 'Welcome back, Discover the fast food',
                    size: 13,
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                  Gap(60),
                  CustomTextField(
                    hint: 'Email Address',
                    isPassowrd: false,
                    controller: emailController,
                  ),
                  Gap(20),
                  CustomTextField(
                    hint: 'Password',
                    isPassowrd: true,
                    controller: passwordController,
                  ),
                  Gap(30),
                   CustomBotton(
                    text: "login",
                    onTap: () {
                      if (formKey.currentState!.validate()) {
                        print('sucsecc');
                      }
                    },
                  ),
                  
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
