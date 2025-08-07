import 'package:agro_ganit/models/user/login_response_model.dart';
import 'package:agro_ganit/routes/app_routes.dart';
import 'package:agro_ganit/services/api_service.dart';
import 'package:agro_ganit/utils/api_urls.dart';
import 'package:agro_ganit/utils/snack_bar.dart';
import 'package:agro_ganit/utils/storage.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginController extends GetxController {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  var isLoading=false.obs;
  final formKey = GlobalKey<FormState>();


  Future<void> login() async {
    if (!formKey.currentState!.validate()) return;

    final data = {
      "email_or_mobile": emailController.text.trim(),
      "password": passwordController.text.trim(),
    };

    try {
      isLoading.value = true;

      final response = await ApiService.post(ApiUrls.login, data);
      isLoading.value = false;

      final loginResponse = LoginResponse.fromJson(response);

      StorageUtil.saveLoginData(loginResponse.toJson());

      SnackbarUtil.success("Success", "Welcome, ${loginResponse.fullName}");

      // navigation
      Get.toNamed(AppRoutes.bottom);

    } catch (e) {
      isLoading.value = false;
      SnackbarUtil.error("Error", e.toString().replaceAll("Exception: ", ""));
    }
  }
}
