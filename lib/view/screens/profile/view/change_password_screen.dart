import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tutor_app/view/components/custom_button/custom_button.dart';
import 'package:tutor_app/view/components/custom_from_card/custom_from_card.dart';
import 'package:tutor_app/view/components/custom_royel_appbar/custom_royel_appbar.dart';

import '../../../components/custom_loader/custom_loader.dart';
import '../controller/profile_controller.dart';

class ChangePasswordScreen extends StatelessWidget {
  ChangePasswordScreen({super.key});

  final ProfileController profileController = Get.find<ProfileController>();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomRoyelAppbar(
        leftIcon: true,
        titleName: 'Change Password',
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Form(
              key: formKey,
              child: Column(
                children: [
                  const SizedBox(height: 20),

                  // ================= OLD PASSWORD =================

                  CustomFormCard(
                    title: 'Old Password',
                    hintText: 'Enter your password',
                    isPassword: true,
                    controller: profileController.oldPasswordController,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Enter old password';
                      }
                      return null;
                    },
                  ),

                  // ================= NEW PASSWORD =================

                  CustomFormCard(
                    title: 'New Password',
                    hintText: 'Enter your password',
                    isPassword: true,
                    controller: profileController.newPasswordController,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Enter new password';
                      } else if (value.length < 6) {
                        return 'Password must be 6+ characters';
                      }
                      return null;
                    },
                  ),

                  // ================= CONFIRM PASSWORD =================

                  CustomFormCard(
                    title: 'Confirm Password',
                    hintText: 'Enter your password',
                    isPassword: true,
                    controller: profileController.confirmPasswordController,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Confirm your password';
                      } else if (value != profileController.newPasswordController.text) {
                        return 'Passwords do not match';
                      }
                      return null;
                    },
                  ),

                  const SizedBox(height: 20),

                  // ================= BUTTON =================

                  Obx(() {
                    return profileController.changePasswordLoading.value
                        ? const CustomLoader()
                        :   CustomButton(
                      onTap: () {
                        if (formKey.currentState!.validate()) {
                          profileController.changePassword();
                        }
                      },
                      title: 'Update Password',
                    );
                  }),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}