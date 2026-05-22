import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/app_routes/app_routes.dart';

class AuthController extends GetxController {
  final FirebaseAuth auth = FirebaseAuth.instance;

  User? get currentUser => auth.currentUser;

  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  RxBool signUpLoading = false.obs;
  RxBool loginLoading = false.obs;
  RxBool forgotPasswordLoading = false.obs;

  /// ================= SIGN UP =================
  Future<void> signUp({
    required String name,
    required String email,
    required String password,
    required String confirmPassword,
  }) async {
    try {
      signUpLoading.value = true;

      UserCredential userCredential =
      await auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      await userCredential.user!.updateDisplayName(name);
      await userCredential.user!.sendEmailVerification();

      Get.snackbar("Success", "Account Created Successfully");
    } on FirebaseAuthException catch   (e) {
      Get.snackbar("Error", e.message ?? "Something went wrong");
    } finally {
      signUpLoading.value = false;
    }
  }

  /// ================= CLEAR SIGN UP DATA =================

  void clearSignUpData() {

    nameController.clear();
    emailController.clear();
    passwordController.clear();
    confirmPasswordController.clear();
  }

  /// ================= LOGIN =================

  Future<void> signIn({
    required String email,
    required String password,
  }) async {

    try {

      loginLoading.value = true;

      // FIREBASE LOGIN

      UserCredential userCredential = await auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      // EMAIL VERIFY CHECK

      if (!userCredential.user!.emailVerified) {
        Get.snackbar(
          "Verify Email",
          "Please verify your email first",
        );

        loginLoading.value = false;

        return;
      }

      // SUCCESS

      Get.snackbar(
        "Success",
        "Login Successful",
      );

      // NAVIGATION

      clearLoginData();

      Get.offAllNamed(AppRoutes.chatScreen);

    } on FirebaseAuthException catch (e) {

      Get.snackbar(
        "Error",
        e.message ?? "Login Failed",
      );

    } finally {

      loginLoading.value = false;
    }
  }

  /// ================= CLEAR LOGIN DATA =================

  void clearLoginData() {

    emailController.clear();
    passwordController.clear();
  }

  /// ================= FORGOT PASSWORD =================

  Future<void> forgotPassword({
    required String email,
  }) async {

    try {

      forgotPasswordLoading.value = true;

      // SEND RESET EMAIL

      await auth.sendPasswordResetEmail(
        email: email,
      );

      Get.snackbar(
        "Success",
        "Password reset link sent to your email",
      );

      // CLEAR EMAIL FIELD

      emailController.clear();

      // GO TO LOGIN SCREEN

      Get.offAllNamed(AppRoutes.loginScreen);

    } on FirebaseAuthException catch (e) {

      Get.snackbar(
        "Error",
        e.message ?? "Something went wrong",
      );

    } finally {

      forgotPasswordLoading.value = false;
    }
  }

  Future<void> logout() async {
    await auth.signOut();
    Get.offAllNamed(AppRoutes.loginScreen);
  }


}