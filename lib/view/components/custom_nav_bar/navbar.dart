import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import '../../../utils/app_colors/app_colors.dart';
import '../../../utils/app_icons/app_icons.dart';
import '../../screens/chat/view/chat_screen.dart';
import '../../screens/find_friend/view/find_friend_screen.dart';
import '../../screens/friends/view/friend_screen.dart';
import '../../screens/profile/view/profile_screen.dart';
import '../custom_text/custom_text.dart';

class NavBar extends StatefulWidget {
  final int currentIndex;

  const NavBar({required this.currentIndex, super.key});

  @override
  State<NavBar> createState() => _NavBarState();
}

class _NavBarState extends State<NavBar> {
  late int bottomNavIndex;

  final List<String> navbarNameList = [
    "Chats".tr,
    "Friends".tr,
    "Find Friends".tr,
    "Profile".tr,
  ];

  final List<String> navIcons = [
    AppIcons.chat,
    AppIcons.user,
    AppIcons.friend,
    AppIcons.user,
  ];

  @override
  void initState() {
    bottomNavIndex = widget.currentIndex;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      height: 85.h,
      width: MediaQuery.of(context).size.width,
      decoration: BoxDecoration(
        color: const Color(0xffFEFEFE),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20.r),
          topRight: Radius.circular(20.r),
        ),
        border: Border.all(
          color: AppColors.grey_03,
          width: 0.2,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 0,
            offset: const Offset(3, 0),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: List.generate(
          navIcons.length,
              (index) => InkWell(
            onTap: () => onTap(index),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SvgPicture.asset(
                  navIcons[index],
                  height: 24.h,
                  width: 24.w,
                  colorFilter: ColorFilter.mode(
                    index == bottomNavIndex
                        ? AppColors.primary
                        : AppColors.grey_03,
                    BlendMode.srcIn,
                  ),
                ),
                SizedBox(height: 5.h),
                CustomText(
                  text: navbarNameList[index],
                  fontSize: 12.w,
                  fontWeight: FontWeight.w400,
                  color: index == bottomNavIndex
                      ? AppColors.primary
                      : AppColors.grey_03,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void onTap(int index) {
    if (index != bottomNavIndex) {
      setState(() {
        bottomNavIndex = index;
      });

      switch (index) {
        case 0:
          Get.offAll(() => ChatScreen());
          break;
        case 1:
          Get.offAll(() => FriendScreen());
          break;
        case 2:
          Get.offAll(() => FindFriendScreen());
          break;
        case 3:
          Get.offAll(() => ProfileScreen());
          break;
      }
    }
  }
}