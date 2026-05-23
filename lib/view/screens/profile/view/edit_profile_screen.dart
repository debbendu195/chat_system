import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tutor_app/view/screens/profile/controller/profile_controller.dart';
import '../../../components/custom_button/custom_button.dart';
import '../../../components/custom_from_card/custom_from_card.dart';
import '../../../components/custom_loader/custom_loader.dart';
import '../../../components/custom_royel_appbar/custom_royel_appbar.dart';

class EditProfileScreen extends StatelessWidget {
  EditProfileScreen({super.key});

  final ProfileController profileController = Get.find<ProfileController>();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomRoyelAppbar(
        leftIcon: true,
        titleName: 'Edit Profile',
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 15),
            child: Form(
              key: formKey,
              child: Column(
                children: [
                  SizedBox(height: 20),
                  CustomFormCard(
                    title: 'Name',
                    hintText: 'Eg Debbendu Paul',
                    controller: profileController.nameController,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your name';
                      }
                      return null;
                    },
                  ),
                  CustomFormCard(
                    title: 'Email',
                    hintText: 'Eg debbendu@gmail.com',
                    readOnly: true,
                    controller: profileController.emailController,
                  ),
                  SizedBox(height: 20),
                  Obx(() {
                    return profileController.updateProfileLoading.value
                        ? const CustomLoader()
                        :   CustomButton(
                      onTap: () {
                        if (formKey.currentState!.validate()) {
                          profileController.updateProfile(
                              name: profileController.nameController.text.trim()
                          );
                        }
                      },
                      title: 'Save Changes',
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