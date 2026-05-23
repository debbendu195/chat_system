import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tutor_app/core/app_routes/app_routes.dart';
import 'package:tutor_app/utils/app_colors/app_colors.dart';
import 'package:tutor_app/view/components/custom_button/custom_button.dart';
import 'package:tutor_app/view/components/custom_from_card/custom_from_card.dart';
import 'package:tutor_app/view/components/custom_text/custom_text.dart';
import 'package:tutor_app/view/screens/auth/controller/auth_controller.dart';

import '../../../components/custom_loader/custom_loader.dart';

class ForgotPasswordScreen extends StatelessWidget {
  ForgotPasswordScreen({super.key});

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
                    text: 'Forgot Password',
                    fontWeight: FontWeight.w700,
                    fontSize: 30,
                  ),
                  SizedBox(height: 8),
                  CustomText(
                    text: 'Enter Your email to receive a password resat a link',
                  ),
                  SizedBox(height: 20),
                  Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      color: AppColors.primary.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(50)
                    ),
                    child: Icon(Icons.lock_reset_rounded, size: 50,),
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
                  SizedBox(height: 15),
                  Obx(() {
                    return authController.forgotPasswordLoading.value
                        ? const CustomLoader()
                        :   CustomButton(
                      onTap: () {
                        if (formKey.currentState!.validate()) {
                          authController.forgotPassword(
                            email: authController.emailController.text.trim(),
                          );
                        }
                      },
                      title: 'Send Reset Link',
                      borderRadius: 15,
                    );
                  }),

                  SizedBox(height: 20),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CustomText(
                        text: 'Dont have an account?',
                      ),
                      const SizedBox(width: 5),
                      GestureDetector(
                        onTap: () {
                          Get.toNamed(AppRoutes.loginScreen,);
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
