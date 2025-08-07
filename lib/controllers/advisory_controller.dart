import 'package:agro_ganit/models/advisory_contact_model.dart';
import 'package:agro_ganit/models/advisory_count_model.dart';
import 'package:agro_ganit/models/advisory_shop_model.dart';
import 'package:agro_ganit/services/api_service.dart';
import 'package:agro_ganit/utils/api_urls.dart';
import 'package:agro_ganit/utils/snack_bar.dart';
import 'package:agro_ganit/utils/storage.dart';
import 'package:get/get.dart';

class AdvisoryController extends GetxController {
  var advisoryShops = <AdvisoryShopModel>[].obs;
  var advisoryCounts = <AdvisoryCountModel>[].obs;

  var currentCrop = "Wheat".obs;
  var distance = 50.0.obs;
  final RxList<AdvisoryContactsModel> advisoryContacts = <AdvisoryContactsModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchAdvisoryCounts();

    fetchAdvisoryContacts();
    fetchAdvisoryShops();

  }

  Future<void> fetchAdvisoryCounts() async {
    try {
      final response = await ApiService.get(
        ApiUrls.advisoryCounts, // Replace with your actual API endpoint
        token: StorageUtil.accessToken,
      );

      if (response is List) {
        advisoryCounts.value =
            response.map((e) => AdvisoryCountModel.fromJson(e)).toList();
      } else {
        SnackbarUtil.error("Error", "Invalid response format");
      }
    } catch (e) {
      SnackbarUtil.error("Error", e.toString().replaceAll("Exception: ", ""));
    }
  }
  Future<void> fetchAdvisoryContacts() async {
    try {
      final response = await ApiService.get(
        ApiUrls.advisoryContacts, // Replace with your real API endpoint
        token: StorageUtil.accessToken,
      );

      if (response is List) {
        advisoryContacts.value =
            response.map((e) => AdvisoryContactsModel.fromJson(e)).toList();
      } else {
        SnackbarUtil.error("Error", "Unexpected response format");
      }
    } catch (e) {
      SnackbarUtil.error("Error", e.toString().replaceAll("Exception: ", ""));
    }
  }

  Future<void> fetchAdvisoryShops() async {
    try {
      final response = await ApiService.get(
       ApiUrls.advisoryShops,
        token: StorageUtil.accessToken,
      );

      if (response is List) {
        advisoryShops.value =
            response.map((e) => AdvisoryShopModel.fromJson(e)).toList();
      } else {
        SnackbarUtil.error("Error", "Unexpected response format");
      }
    } catch (e) {
      SnackbarUtil.error("Error", e.toString().replaceAll("Exception: ", ""));
    }
  }


}