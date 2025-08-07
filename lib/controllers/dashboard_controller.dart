import 'dart:developer';

import 'package:agro_ganit/models/crop_model.dart';
import 'package:agro_ganit/models/user/user_profile_model.dart';
import 'package:agro_ganit/services/api_service.dart';
import 'package:agro_ganit/utils/api_urls.dart';
import 'package:agro_ganit/utils/snack_bar.dart';
import 'package:agro_ganit/utils/storage.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
class DashboardController extends GetxController {

  @override
  void onInit() {
    fetchUserProfile();
    fetchMyCrops();

    // TODO: implement onInit
    super.onInit();
  }

  var crops = <CropModel>[].obs;
  var isLoading = false.obs;

  final List<Map<String, dynamic>> tasks = [
    {
      'icon': Icons.water_drop,
      'title': 'Irrigation - Wheat Field',
      'time': 'Tomorrow, 6:00 AM'
    },
    {
      'icon': Icons.local_hospital,
      'title': 'Apply Fertilizer - Potato Field',
      'time': 'June 2, 8:00 AM'
    },
  ];  final List<Map<String, dynamic>> recentActivities = [
    {
      'icon': Icons.water_drop,
      'title': 'Irrigation Completed',
      'time': 'Wheat Field - 2 hours ago',
      'detail': 'Water used: 2500 liters',
    },
    {
      'icon': Icons.local_hospital,
      'title': 'Expense Added',
      'time': 'Fertilizer Purchase - Yesterday',
      'detail': 'Amount: 120.50',
    },
  ];


  Future<void> fetchUserProfile() async {
    final token = StorageUtil.accessToken;

    try {
      isLoading.value = true;

      final response = await ApiService.get(ApiUrls.profile, token: token);
      isLoading.value = false;


      log('user profile----$response');
      final profile = UserProfile.fromJson(response);
      StorageUtil.saveProfile(profile);

      // SnackbarUtil.success("Success", "Profile loaded and saved.");

    } catch (e) {
      isLoading.value = false;
      SnackbarUtil.error("Error", e.toString().replaceAll("Exception: ", ""));
    }
  }
  Future<void> fetchMyCrops() async {
    try {
      isLoading.value = true;
      final response = await ApiService.get(ApiUrls.myCrops,
          token: StorageUtil.accessToken);

      if (response != null && response['data'] is List) {
        crops.value =
            (response['data'] as List).map((e) => CropModel.fromJson(e)).toList();
      }

      isLoading.value = false;
    } catch (e) {
      isLoading.value = false;
      Get.snackbar("Error", e.toString());
    }
  }

}
