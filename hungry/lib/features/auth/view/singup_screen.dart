import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:hungry/core/constants/app_colors.dart';
import 'package:hungry/features/auth/widgets/custom_botton.dart';
import 'package:hungry/widgets/custom_text.dart';
import 'package:hungry/widgets/custom_text_field.dart';

class SingupScreen extends StatelessWidget {
  const SingupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController emailController = TextEditingController();
    TextEditingController passwordController = TextEditingController();
    TextEditingController confirmPasswordController = TextEditingController();
    TextEditingController nameController = TextEditingController();
    final GlobalKey<FormState> formkey = GlobalKey<FormState>();
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: AppColors.primaryColor,
        body: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Form(
              key: formkey,
              child: Column(
                children: [
                  Gap(100),
                  SvgPicture.asset('assets/logo/logo.svg'),
                  Gap(60),
                  CustomTextField(
                    hint: 'Full Name',
                    isPassowrd: false,
                    controller: nameController,
                  ),
                  Gap(20),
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
                  Gap(20),
                  CustomTextField(
                    hint: 'Confirm Password',
                    isPassowrd: true,
                    controller: confirmPasswordController,
                  ),
                  Gap(30),
                  CustomBotton(
                    text: "SignUp",
                    onTap: () {
                      if (formkey.currentState!.validate()) {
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
