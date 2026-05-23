import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:tutor_app/utils/app_colors/app_colors.dart';
import 'package:tutor_app/view/components/custom_button/custom_button.dart';
import 'package:tutor_app/view/components/custom_royel_appbar/custom_royel_appbar.dart';
import 'package:tutor_app/view/components/custom_text_field/custom_text_field.dart';

import '../../../components/custom_nav_bar/navbar.dart';
import '../../../components/custom_text/custom_text.dart';

class FindFriendScreen extends StatelessWidget {
  const FindFriendScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomRoyelAppbar(
        leftIcon: false,
        titleName: 'Find People',
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Column(
              children: [
                CustomTextField(
                  prefixIcon: Icon(Icons.search),
                  hintText: 'Search People',
                  fieldBorderColor: AppColors.grey_02,
                ),
                SizedBox(height: 20),
                Card(
                    child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 28,
                        backgroundColor: AppColors.primary,
                        child: CustomText(
                          text: FirebaseAuth
                              .instance.currentUser!.displayName![0]
                              .toUpperCase(),
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(
                        width: 16,
                      ),
                      Expanded(
                        child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomText(text: FirebaseAuth.instance.currentUser!.displayName!),
                            CustomText(text: FirebaseAuth.instance.currentUser!.email!),
                          ],
                      )),
                      CustomButton(onTap: (){},height: 30, width: 90, title: 'Add Friends', fontSize: 12,)

                    ],
                  ),
                ))
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: NavBar(currentIndex: 2),
    );
  }
}
