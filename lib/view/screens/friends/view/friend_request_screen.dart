import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tutor_app/view/components/custom_royel_appbar/custom_royel_appbar.dart';

import '../../../components/custom_button/custom_button.dart';
import '../../../components/custom_text/custom_text.dart';
import '../controller/friend_request_controller.dart';
import '../widget/custom_tabBar.dart';

final FriendRequestController friendRequestController = Get.find<FriendRequestController>();

class FriendRequestScreen extends StatelessWidget {
  const FriendRequestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: const Color(0xfff8f9fe),
      appBar: CustomRoyelAppbar(
        leftIcon: true,
        titleName: 'Friend Request',
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ================= TAB BAR AREA =================
              Obx(() => CustomChatTabbar(
                    tabs: friendRequestController.tabNames,
                    selectedIndex: friendRequestController.currentIndex.value,
                    selectedColor: const Color(0xff6342e8),
                    onTabSelected: (index) {
                      friendRequestController.currentIndex.value = index;
                    },
                  )),

              SizedBox(height: 24.h),

              // ================= CONTENT AREA =================
              Expanded(child: Obx(() {
                // Received View (Index 0)
                if (friendRequestController.currentIndex.value == 0) {
                  return ListView.builder(
                    itemCount: 1,
                    padding: EdgeInsets.zero,
                    itemBuilder: (context, index) {
                      return Container(
                        padding: EdgeInsets.all(16.w),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20.r),
                          border: Border.all(
                              color: const Color(0xffe8e8fc), width: 1.5.w),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Profile Avatar
                                CircleAvatar(
                                  radius: 24.r,
                                  backgroundColor: const Color(0xff6342e8),
                                  child: CustomText(
                                    text: "P",
                                    color: Colors.white,
                                    fontSize: 20.sp,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SizedBox(width: 12.w),
                                // User Info
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      CustomText(
                                        text: "Pro",
                                        fontSize: 18.sp,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.black87,
                                      ),
                                      SizedBox(height: 4.h),
                                      CustomText(
                                        text: "programmerdear@gmail.com",
                                        fontSize: 14.sp,
                                        color: Colors.grey.shade600,
                                      ),
                                    ],
                                  ),
                                ),
                                // Date Text
                                CustomText(
                                  text: "9/9/2025",
                                  color: Colors.grey.shade500,
                                  fontSize: 13.sp,
                                ),
                              ],
                            ),
                            SizedBox(height: 20.h),

                            // Action Buttons Area
                            Row(
                              children: [
                                Expanded(
                                  child: CustomButton(
                                    title: 'Decline',
                                    onTap: () {},
                                    fillColor: Colors.transparent,
                                    isBorder: true,
                                    borderWidth: 1,
                                    borderRadius: 15,
                                    textColor: const Color(0xffe15a4d),
                                  ),
                                ),
                                SizedBox(width: 12.w),
                                Expanded(
                                  child: CustomButton(
                                    title: 'Accept',
                                    onTap: () {},
                                    isBorder: true,
                                    borderWidth: 2,
                                    borderRadius: 15,
                                    textColor: Colors.white,
                                    // icon: Icons.check,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                  );
                }

                // Sent View (Index 1)
                else {
                  return Center(
                    child: CustomText(
                      text: "No Sent Requests Found",
                      fontSize: 16.sp,
                      color: Colors.grey,
                      fontWeight: FontWeight.w500,
                    ),
                  );
                }
              }))
            ],
          ),
        ),
      ),
    );
  }
}
