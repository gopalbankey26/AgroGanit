import 'package:agro_ganit/services/api_service.dart';
import 'package:agro_ganit/utils/api_urls.dart';
import 'package:agro_ganit/utils/snack_bar.dart';
import 'package:agro_ganit/utils/storage.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class CropController extends GetxController {
  final formKey = GlobalKey<FormState>();

  var isLoading=false.obs;
  String selectedIrrigation = 'Canal';
  DateTime? sowingDate;
  final TextEditingController fieldNameController = TextEditingController();
  final TextEditingController cropNameController = TextEditingController();
  final TextEditingController fieldSizeController = TextEditingController();
  final TextEditingController cropTypeController = TextEditingController();
  final TextEditingController notesController = TextEditingController();

  var selectedUnit = 'Acres'.obs;
  var selectedCrop = 'type1'.obs;

  var landType=['Acres', 'Bigha' ,'hectares'];
  var cropType=['type1', 'type2' ,'type3'];

  void selectIrrigation(String source) {
    selectedIrrigation = source;
    update();
  }

  void setSowingDate(DateTime date) {
    sowingDate = date;
    update();
  }


  Future<void> saveCrop() async {
    if (
        sowingDate == null) {
      SnackbarUtil.error("Error", "Please enter showing date");
      return;
    }

    final token = StorageUtil.accessToken;

    final data = {
      "field_name": fieldNameController.text.trim(),
      "crop_name": cropNameController.text.trim(),
      "field_size": fieldSizeController.text.trim(),
      "size_unit": selectedUnit.value,
      "crop_type": selectedCrop.value,
      "sowing_date": sowingDate != null
          ? DateFormat('yyyy-MM-dd').format(sowingDate!)
          : null,
      "irrigation_source": selectedIrrigation,
      "notes": notesController.text.trim(),
      "field_unit":selectedUnit.value,

    };

    try {
      isLoading.value = true;

      final response = await ApiService.post(ApiUrls.addCrop, data, token: token);
      isLoading.value = false;

      final message = response['success'] ?? "Crop saved successfully";

      SnackbarUtil.success("Success", message);

      clearForm();

    } catch (e) {
      isLoading.value = false;
      SnackbarUtil.error("Error", e.toString().replaceAll("Exception: ", ""));
    }
  }

  void clearForm() {
    fieldNameController.clear();
    cropNameController.clear();
    fieldSizeController.clear();
    cropTypeController.clear();
    notesController.clear();
    sowingDate = null;
    selectedIrrigation = 'Canal';
    update();
  }

}
