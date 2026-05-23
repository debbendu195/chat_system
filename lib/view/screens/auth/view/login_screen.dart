import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tutor_app/core/app_routes/app_routes.dart';
import 'package:tutor_app/utils/app_colors/app_colors.dart';
import 'package:tutor_app/view/components/custom_button/custom_button.dart';
import 'package:tutor_app/view/components/custom_from_card/custom_from_card.dart';
import 'package:tutor_app/view/components/custom_text/custom_text.dart';
import 'package:tutor_app/view/screens/auth/controller/auth_controller.dart';

import '../../../components/custom_loader/custom_loader.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  final AuthController authController = Get.find<AuthController>();

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: Form(
            key: formKey,
            child: SizedBox(
              height: MediaQuery.of(context).size.height * 0.9,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    height: 100,
                    width: 100,
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Icon(
                      Icons.chat_bubble_rounded,
                      color: AppColors.white,
                      size: 60,
                    ),
                  ),
                  const SizedBox(height: 20),
                  CustomText(
                    text: 'Welcome Back!',
                    fontWeight: FontWeight.w700,
                    fontSize: 30,
                  ),
                  const SizedBox(height: 8),
                  CustomText(
                    text: 'Sign in to continue with friends and family',
                  ),
                  const SizedBox(height: 20),
                  CustomFormCard(
                    title: 'Email',
                    hintText: 'Enter your email',
                    controller: authController.emailController,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your email';
                      }
                      return null;
                    },
                  ),
                  CustomFormCard(
                    title: 'Password',
                    hintText: 'Enter your password',
                    isPassword: true,
                    controller: authController.passwordController,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your password';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 15),
                  Obx(() {
                    return authController.loginLoading.value
                        ? const CustomLoader()
                        :   CustomButton(
                      onTap: () {
                        if (formKey.currentState!.validate()) {
                          authController.signIn(
                            email: authController.emailController.text.trim(),
                            password: authController.passwordController.text.trim(),
                          );
                        }
                      },
                      title: 'Sign In',
                      borderRadius: 15,
                    );
                  }),

                  const SizedBox(height: 20),

                  // ================= FORGET PASSWORD =================

                  InkWell(
                    onTap: () {
                      Get.toNamed(AppRoutes.forgotPasswordScreen);
                    },
                    child: CustomText(
                      text: 'Forget Password?',
                      color: AppColors.primary,
                    ),
                  ),

                  const SizedBox(height: 20),

                  // ================= DIVIDER =================

                  Row(
                    children: [
                      Expanded(
                        child: Divider(
                          color: AppColors.borderClr,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                        ),
                        child: CustomText(
                          text: 'OR',
                        ),
                      ),
                      Expanded(
                        child: Divider(
                          color: AppColors.borderClr,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // ================= REGISTER =================

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CustomText(
                        text: 'Dont have an account?',
                      ),
                      const SizedBox(width: 5),
                      GestureDetector(
                        onTap: () {
                          Get.toNamed(
                            AppRoutes.registerScreen,
                          );
                        },
                        child: CustomText(
                          text: 'Sign Up',
                          color: AppColors.primary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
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
