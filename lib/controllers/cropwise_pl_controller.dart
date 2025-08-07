import 'package:agro_ganit/models/crop_wise_%20model.dart';
import 'package:agro_ganit/services/api_service.dart';
import 'package:agro_ganit/utils/api_urls.dart';
import 'package:agro_ganit/utils/storage.dart';
import 'package:get/get.dart';

class CropwisePLController extends GetxController {
  bool isLoading = false;
  List<CropWiseModel> cropList = [];
  String? expandedCrop;

  @override
  void onInit() {
    super.onInit();
    fetchCropWiseData();
  }

  Future<void> fetchCropWiseData() async {
    try {
      isLoading = true;
      update();

      final response = await ApiService.get(
        ApiUrls.cropWisePL, // Update with your endpoint
        token: StorageUtil.accessToken,
      );

      if (response is List) {
        cropList = response.map((e) => CropWiseModel.fromJson(e)).toList();
      } else {
        cropList = [];
      }
    } catch (e) {
      cropList = [];
    } finally {
      isLoading = false;
      update();
    }
  }

  void toggleExpanded(String? cropName) {
    expandedCrop = expandedCrop == cropName ? null : cropName;
    update();
  }
}