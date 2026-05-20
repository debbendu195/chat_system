import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/app_routes/app_routes.dart';
import '../../../utils/app_colors/app_colors.dart';
import '../../components/custom_text/custom_text.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Future.delayed(const Duration(seconds: 3), () {
        Get.offAllNamed(AppRoutes.loginScreen);
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              height: 120,
              width: 120,
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(30),
              ),
              child: Icon(
                Icons.chat_bubble_rounded,
                color: AppColors.primary,
                size: 60,
              ),
            ),
            SizedBox(height: 32),
            CustomText(
              text: 'ChatApp',
              fontSize: 18,
              color: AppColors.white,
              fontWeight: FontWeight.bold,
            ),
            SizedBox(height: 16),
            CustomText(
              text: 'Connect With Friends Instantly',
              color: AppColors.white.withOpacity(0.8),
            ),
            SizedBox(height: 64),
            CircularProgressIndicator(
              color: AppColors.white,
              strokeWidth: 2,
            )
          ],
        ),
      ),
    );
  }
}