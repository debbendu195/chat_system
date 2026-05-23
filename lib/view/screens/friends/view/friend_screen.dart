import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tutor_app/core/app_routes/app_routes.dart';
import 'package:tutor_app/view/components/custom_button/custom_button.dart';
import 'package:tutor_app/view/components/custom_text/custom_text.dart';

import '../../../../utils/app_colors/app_colors.dart';
import '../../../components/custom_nav_bar/navbar.dart';
import '../../../components/custom_text_field/custom_text_field.dart';

class FriendScreen extends StatelessWidget {
  const FriendScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 18),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: Center(
                      child: CustomText(
                        text: 'Friends',
                        fontWeight: FontWeight.w600,
                        fontSize: 20,
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: (){
                      Get.toNamed(AppRoutes.friendRequestScreen);
                    },
                    child: Icon(Icons.person_add_alt_1)
                  ),
                ],
              ),
              SizedBox(height: 15),
              CustomTextField(
                prefixIcon: Icon(Icons.search),
                hintText: 'Search People',
                fieldBorderColor: AppColors.grey_02,
              ),
              Expanded(
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        height: 100,
                        width: 100,
                        decoration: BoxDecoration(
                          color: AppColors.primary.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(50),
                        ),
                        child: Icon(
                          Icons.groups,
                          size: 50,
                          color: AppColors.primary,
                        ),
                      ),
                      SizedBox(height: 10),
                      CustomText(
                        text: 'No Friends Yet',
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                      ),
                      CustomText(
                        text: 'Add friends to start chating with them',
                        fontSize: 12,
                        fontWeight: FontWeight.w300,
                      ),
                      SizedBox(height: 10),
                      CustomButton(
                        onTap: () {},
                        height: 50,
                        width: 250,
                        title: 'View Friend Requests',
                        borderRadius: 15,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: NavBar(currentIndex: 1),
    );
  }
}
