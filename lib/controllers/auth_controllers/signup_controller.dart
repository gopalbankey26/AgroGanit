import 'package:agro_ganit/routes/app_routes.dart';
import 'package:agro_ganit/services/api_service.dart';
import 'package:agro_ganit/utils/api_urls.dart';
import 'package:agro_ganit/utils/snack_bar.dart';
import 'package:agro_ganit/views/auth_views/set_password_screen.dart';
import 'package:agro_ganit/views/auth_views/verify_otp.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SignUpController extends GetxController {
  final nameController = TextEditingController();
  final mobileController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final referralController = TextEditingController();
  final otpCode = "".obs;  // store 6 digit otp

  final formKey = GlobalKey<FormState>();

  var isLoading = false.obs;

  Future<void> createAccount() async {
    if (!formKey.currentState!.validate()) return;

    final data = {
      "full_name": nameController.text.trim(),
      "email": emailController.text.trim(),
      "mobile": mobileController.text.trim(),
    };

    try {
      isLoading.value = true;

      final response = await ApiService.post(ApiUrls.register, data);
      isLoading.value = false;

      final message = response['detail'] ?? 'Account created successfully';

      SnackbarUtil.success("Success", message);

      // navigate to OTP verification page
      // Get.toNamed('/verifyOtp');

      Get.to(()=>VerifyOtpScreen());

    } catch (e) {
      isLoading.value = false;
      SnackbarUtil.error("Error", e.toString().replaceAll("Exception: ", ""));
    }
  }

  Future<void> verifyOtp() async {
    if (!formKey.currentState!.validate()) return;

    final data = {
      "email": emailController.text.trim(),
      "otp": otpCode.value.trim(),
    };


    try {
      isLoading.value = true;

      final response = await ApiService.post(ApiUrls.verifyOtp, data);
      isLoading.value = false;

      final message = response['detail'] ?? "OTP verified successfully. Now set password.";

      SnackbarUtil.success("Success", message);

      // navigate to set password screen
      // Get.toNamed('/setPassword');

      Get.to(()=>SetPasswordScreen());

    } catch (e) {
      isLoading.value = false;
      SnackbarUtil.error("Error", e.toString().replaceAll("Exception: ", ""));
    }
  }


  Future<void> setPassword() async {
    if (!formKey.currentState!.validate()) return;

    if (passwordController.text.trim() != confirmPasswordController.text.trim()) {
      SnackbarUtil.error("Error", "Passwords do not match");
      return;
    }

    final data = {
      "email_or_mobile": emailController.text.trim(),
      "password": passwordController.text.trim(),
      "confirm_password": confirmPasswordController.text.trim(),
    };

    try {
      isLoading.value = true;

      final response = await ApiService.post(ApiUrls.createPassword, data);
      isLoading.value = false;

      final message = response['detail'] ?? "Password set successfully";

      SnackbarUtil.success("Success", message);

      // navigate to login page
      Get.offAllNamed(AppRoutes.login);

    } catch (e) {
      isLoading.value = false;
      SnackbarUtil.error("Error", e.toString().replaceAll("Exception: ", ""));
    }
  }




  @override
  void onClose() {
    nameController.dispose();
    mobileController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    referralController.dispose();
    super.onClose();
  }
}
