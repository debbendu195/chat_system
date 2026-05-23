import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tutor_app/utils/app_colors/app_colors.dart';
import 'package:tutor_app/view/components/custom_button/custom_button.dart';
import 'package:tutor_app/view/components/custom_from_card/custom_from_card.dart';
import 'package:tutor_app/view/components/custom_loader/custom_loader.dart';
import 'package:tutor_app/view/components/custom_text/custom_text.dart';
import 'package:tutor_app/view/screens/auth/controller/auth_controller.dart';

import '../../../../core/app_routes/app_routes.dart';

class RegisterScreen extends StatelessWidget {
  RegisterScreen({super.key});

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
                  CustomText(
                    text: 'Create Account',
                    fontWeight: FontWeight.w700,
                    fontSize: 30,
                  ),
                  SizedBox(
                    height: 8,
                  ),
                  CustomText(
                    text: 'Fill in your details to get started',
                  ),
                  SizedBox(
                    height: 20,
                  ),

                  CustomFormCard(
                    title: 'Name',
                    hintText: 'Enter your name',
                    controller: authController.nameController,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your full name';
                      }
                      return null;
                    },
                  ),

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
                        return 'Please enter your full password';
                      }
                      return null;
                    },
                  ),

                  CustomFormCard(
                    title: 'Confirm Password',
                    hintText: 'Enter your password',
                    isPassword: true,
                    controller: authController.confirmPasswordController,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please confirm your password';
                      } else if (value != authController.passwordController.value.text) {
                        return 'Passwords do not match';
                      }
                      return null;
                    },
                  ),

                  SizedBox(
                    height: 15,
                  ),

                  Obx(() {
                    return authController.signUpLoading.value
                        ? const CustomLoader()
                        :  CustomButton(
                      onTap: () {
                        if (formKey.currentState!.validate()) {
                          authController.signUp( name: authController.nameController.text.trim(),
                            email: authController.emailController.text.trim(),
                            password: authController.passwordController.text.trim(),
                            confirmPassword: authController.confirmPasswordController.text.trim(),);
                        }
                      },
                      title: 'Sign Up',
                      borderRadius: 15,
                    );
                  }),

                  SizedBox(
                    height: 20,
                  ),

                  CustomText(
                    text: 'Forget Password?',
                    color: AppColors.primary,
                  ),

                  SizedBox(
                    height: 20,
                  ),

                  Row(
                    children: [
                      Expanded(
                        child: Divider(
                          color: AppColors.borderClr,
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16),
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

                  SizedBox(
                    height: 20,
                  ),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CustomText(
                        text: 'Dont have an account?',
                      ),
                      SizedBox(width: 5),
                      GestureDetector(
                        onTap: (){
                          Get.toNamed(AppRoutes.loginScreen);
                        },
                        child: CustomText(
                          text: 'Sign In',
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
