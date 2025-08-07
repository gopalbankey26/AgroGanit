import 'dart:developer';

import 'package:agro_ganit/routes/app_routes.dart';
import 'package:agro_ganit/utils/storage.dart';
import 'package:get/get.dart';

class SplashController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    _navigateToNext();
  }

  void _navigateToNext() async {
    await Future.delayed(const Duration(seconds: 3));

    final token = StorageUtil.accessToken;

    if (token != null && token.isNotEmpty) {
      log('token-----$token');
      // user already logged in
      Get.offAllNamed(AppRoutes.bottom); // or AppRoutes.home
    } else {
      // go to login
      Get.offAllNamed(AppRoutes.login);
    }
  }
}
