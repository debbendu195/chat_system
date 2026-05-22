import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/app_routes/app_routes.dart';
import '../../../../utils/app_colors/app_colors.dart';
import '../../../../utils/app_const/app_const.dart';
import '../../../components/custom_nav_bar/navbar.dart';
import '../../../components/custom_netwrok_image/custom_network_image.dart';
import '../../../components/custom_royel_appbar/custom_royel_appbar.dart';
import '../../../components/custom_show_dialog/custom_show_dialog.dart';
import '../../../components/custom_text/custom_text.dart';
import '../../auth/controller/auth_controller.dart';

class ProfileScreen extends StatelessWidget {
  ProfileScreen({super.key});

  final AuthController authController = Get.find<AuthController>();

  @override
  Widget build(BuildContext context) {
    final user = authController.currentUser;

    return Scaffold(
      appBar: CustomRoyelAppbar(
        titleName: 'Profile',
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Center(
              child: Column(
                children: [

                  CustomNetworkImage(
                    imageUrl: AppConstants.girlsPhoto,
                    height: 80,
                    width: 80,
                    boxShape: BoxShape.circle,
                  ),

                  SizedBox(height: 10,),

                  // ✅ CHANGE HERE (dynamic name)
                  CustomText(
                    left: 8,
                    text: user?.displayName ?? 'No Name',
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    textAlign: TextAlign.start,
                  ),

                  // ✅ CHANGE HERE (dynamic email)
                  CustomText(
                    left: 8,
                    text: user?.email ?? 'No Email',
                    fontSize: 15,
                    fontWeight: FontWeight.w400,
                    textAlign: TextAlign.start,
                  ),

                  SizedBox(height: 20,),

                  GestureDetector(
                    onTap: () {
                      Get.toNamed(AppRoutes.editProfileScreen);
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 10),
                      height: 60,
                      width: double.infinity,
                      decoration: BoxDecoration(
                          color: AppColors.black.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(10)),
                      child: Row(
                        children: [
                          Row(
                            children: [
                              Icon(Icons.person),
                              SizedBox(width: 10,),
                              CustomText(text: 'Edit Profile'),
                            ],
                          ),
                          Spacer(),
                          Icon(Icons.keyboard_arrow_right)
                        ],
                      ),
                    ),
                  ),

                  SizedBox(height: 15,),

                  GestureDetector(
                    onTap: () {
                      Get.toNamed(AppRoutes.changePasswordScreen);
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 10),
                      height: 60,
                      width: double.infinity,
                      decoration: BoxDecoration(
                          color: AppColors.black.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(10)),
                      child: Row(
                        children: [
                          Row(
                            children: [
                              Icon(Icons.verified_user,
                                  color: Colors.deepPurple),
                              SizedBox(width: 10,),
                              CustomText(text: 'Change Password'),
                            ],
                          ),
                          Spacer(),
                          Icon(Icons.keyboard_arrow_right)
                        ],
                      ),
                    ),
                  ),

                  SizedBox(height: 15,),

                  GestureDetector(
                    onTap: () {},
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 10),
                      height: 60,
                      width: double.infinity,
                      decoration: BoxDecoration(
                          color: AppColors.black.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(10)),
                      child: Row(
                        children: [
                          Row(
                            children: [
                              Icon(Icons.restore_from_trash_rounded,
                                  color: AppColors.red),
                              SizedBox(width: 10,),
                              CustomText(text: 'Delete Account'),
                            ],
                          ),
                          Spacer(),
                          Icon(Icons.keyboard_arrow_right)
                        ],
                      ),
                    ),
                  ),

                  SizedBox(height: 15,),

                  GestureDetector(
                    onTap: () {
                      showDialog(
                        context: context,
                        builder: (ctx) => AlertDialog(
                          backgroundColor: AppColors.white,
                          insetPadding: const EdgeInsets.all(8),
                          contentPadding: const EdgeInsets.all(8),
                          content: SizedBox(
                            width: MediaQuery.sizeOf(context).width,
                            child: CustomShowDialog(
                              textColor: AppColors.black,
                              buttonTextColor: AppColors.white,
                              title: "Logout Your Account",
                              discription: "Are you sure you want to Logout?",
                              showRowButton: true,
                              showCloseButton: true,
                              leftTextButton: "Yes",
                              rightTextButton: "No",
                              leftOnTap: () {
                                authController.logout();
                              },
                              rightOnTap: () {
                                Get.back();
                              },
                            ),
                          ),
                        ),
                      );
                    },
                    child: Container(
                      width: MediaQuery.sizeOf(context).width,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        gradient: const LinearGradient(
                          colors: [Color(0xffEF4444), Color(0xff1E1E1E)],
                        ),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.logout, color: Colors.white,),
                          SizedBox(width: 15,),
                          CustomText(
                            text: "Logout",
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                            color: AppColors.white,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      bottomNavigationBar: NavBar(currentIndex: 3),
    );
  }
}