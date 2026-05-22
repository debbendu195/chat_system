import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';


class ProfileController extends GetxController {
  final FirebaseAuth auth = FirebaseAuth.instance;

  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  RxBool updateProfileLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    User? currentUser = auth.currentUser;
    if (currentUser != null) {
      nameController.text = currentUser.displayName ?? "";
      emailController.text = currentUser.email ?? "";
    }
  }

  Future<void> updateProfile({
    required String name,
  }) async {

    try {
      updateProfileLoading.value = true;
      User? currentUser = auth.currentUser;
      if (currentUser == null) {
        Get.snackbar(
          "Error",
          "User not found",
        );
        return;
      }
      await currentUser.updateDisplayName(name);
      await currentUser.reload();
      Get.snackbar(
        "Success",
        "Profile Updated Successfully",
      );
    } on FirebaseAuthException catch (e) {
      Get.snackbar(
        "Error",
        e.message ?? "Something went wrong",
      );
    } finally {
      updateProfileLoading.value = false;
    }
  }

  final TextEditingController oldPasswordController = TextEditingController();
  final TextEditingController newPasswordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  // ================= LOADING =================

  RxBool changePasswordLoading = false.obs;

  // ================= CHANGE PASSWORD =================

  Future<void> changePassword() async {
    try {
      changePasswordLoading.value = true;
      User? user = auth.currentUser;
      if (user == null || user.email == null) {
        Get.snackbar(
          "Error",
          "User not found",
        );
        return;
      }

      AuthCredential credential = EmailAuthProvider.credential(
        email: user.email!,
        password: oldPasswordController.text.trim(),
      );

      await user.reauthenticateWithCredential(credential);

      // ================= UPDATE PASSWORD =================

      await user.updatePassword(
        newPasswordController.text.trim(),
      );

      Get.snackbar(
        "Success",
        "Password updated successfully",
      );

      clearFields();

    } on FirebaseAuthException catch (e) {

      Get.snackbar(
        "Error",
        e.message ?? "Something went wrong",
      );

    } finally {

      changePasswordLoading.value = false;
    }
  }

  // ================= CLEAR =================

  void clearFields() {

    oldPasswordController.clear();
    newPasswordController.clear();
    confirmPasswordController.clear();
  }

  @override
  void onClose() {

    oldPasswordController.dispose();
    newPasswordController.dispose();
    confirmPasswordController.dispose();

    super.onClose();
  }



}