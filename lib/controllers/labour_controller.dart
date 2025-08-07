import 'package:agro_ganit/models/labour_attendance_model.dart';
import 'package:agro_ganit/services/api_service.dart';
import 'package:agro_ganit/utils/api_urls.dart';
import 'package:agro_ganit/utils/snack_bar.dart';
import 'package:agro_ganit/utils/storage.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:agro_ganit/models/labour_model.dart';

class LabourController extends GetxController {
  final formKey = GlobalKey<FormState>();

  final TextEditingController searchCtrl = TextEditingController();
  final searchQuery = ''.obs;

  var selectedType='All'.obs;

  List<LabourAttendanceModel> get filteredLabourList {
    final type = selectedType.value.toLowerCase();
    final query = searchQuery.value.toLowerCase();

    return labourAttendanceList.where((e) {
      final matchesType = (type == 'all') || (e.status?.toLowerCase() == type);
      final matchesSearch = e.labour?.name?.toLowerCase().contains(query) ?? false;
      return matchesType && matchesSearch;
    }).toList();
  }



  var isLoading=false.obs;
  RxList<LabourModel> labours = <LabourModel>[].obs;
  RxList<LabourModel> attendanceList = <LabourModel>[].obs;
  final nameController = TextEditingController();
  final mobileController = TextEditingController();
  final wageController = TextEditingController();
  final addressController = TextEditingController();
  final RxString selectedGender = ''.obs;
  RxString filterStatus = 'All'.obs;
  Rx<DateTime> selectedDate = DateTime.now().obs;
  RxString selectedLanguage = 'EN'.obs;

  @override
  void onInit() {
    super.onInit();
    fetchLabourAttendance();// load data at controller startup
    fetchLabours();
  }



  Future<void> fetchLabours() async {
    try {
      isLoading.value = true;

      final response = await ApiService.get(
        ApiUrls.labourList, // Make sure this is defined in your ApiUrls
        token: StorageUtil.accessToken,
      );


      print(response);
      if (response is List) {
        labours.value = response.map((e) => LabourModel.fromJson(e)).toList();
        print('lenght${labours.length}');
      } else {
        SnackbarUtil.error("Error", "Unexpected response from server.");
      }

      isLoading.value = false;
    } catch (e) {
      isLoading.value = false;
      SnackbarUtil.error("Error", e.toString().replaceAll("Exception: ", ""));
    }
  }

  RxList<LabourAttendanceModel> labourAttendanceList = <LabourAttendanceModel>[].obs;

  Future<void> fetchLabourAttendance() async {
    try {
      isLoading.value = true;

      final response = await ApiService.get(
       ApiUrls.labourAttendanceList,
        token: StorageUtil.accessToken,
      );

      if (response is List) {
        labourAttendanceList.value =
            response.map((e) => LabourAttendanceModel.fromJson(e)).toList();
      } else {
        SnackbarUtil.error("Error", "Invalid response format");
      }

      isLoading.value = false;
    } catch (e) {
      isLoading.value = false;
      SnackbarUtil.error("Error", e.toString().replaceAll("Exception: ", ""));
    }
  }


  final searchController = TextEditingController();

  // UI-only placeholders. Replace with actual logic/API later.

  void changeDate(DateTime date) {
    selectedDate.value = date;
  }

  void setFilter(String status) {
    filterStatus.value = status;
  }

  void switchLanguage(String lang) {
    selectedLanguage.value = lang;
  }

  void clearSearch() {
    searchController.clear();
  }

  void markAttendance(String name, String status) {
    final index = labours.indexWhere((labour) => labour.name == name);
    if (index != -1) {
      labours[index].attendanceStatus = status;
      labours.refresh(); // Refresh the UI
    }
  }


  Future<void> markAttendanceById(String id,String status) async {

    if (selectedDate.value == null) {
      SnackbarUtil.error("Error", "Please select a date");
      return;
    }


    final data = {
      "labour": id,
      "date": selectedDate.value.toString().split(" ").first, // format: YYYY-MM-DD
      "status": status // should be 'present' or 'absent'
    };

    try {
      isLoading.value = true;

      final response = await ApiService.post(ApiUrls.markAttendance, data,
          token: StorageUtil.accessToken);

      isLoading.value = false;

      final message = response['message'] ?? "Attendance marked successfully";
      SnackbarUtil.success("Success", message);
      fetchLabourAttendance();// load data at controller startup

      // Navigator.pop(Get.context!);

      // optionally refresh attendance list
    } catch (e) {
      isLoading.value = false;
      SnackbarUtil.error("Error", e.toString().replaceAll("Exception: ", ""));
    }
  }



  Future<void> addLabour() async {
    if (
        selectedGender.value.isEmpty) {
      SnackbarUtil.error("Error", "Please select gender");
      return;
    }

    final data = {
      "name": nameController.text.trim(),
      "mobile": mobileController.text.trim(),
      "daily_wage": wageController.text.trim(),
      "gender": selectedGender.value.toLowerCase(),
      "address": addressController.text.trim(),
    };

    try {
      isLoading.value = true;
      final response = await ApiService.post(ApiUrls.addLabour, data,
          token: StorageUtil.accessToken);

      isLoading.value = false;

      final message = response['message'] ?? "Labour added successfully";
      SnackbarUtil.success("Success", message);
       Navigator.pop(Get.context!);
      clearForm();
      fetchLabours();

      // optionally navigate or refresh list

    } catch (e) {
      isLoading.value = false;
      SnackbarUtil.error("Error", e.toString().replaceAll("Exception: ", ""));
    }
  }

  void clearForm() {
    nameController.clear();
    mobileController.clear();
    wageController.clear();
    addressController.clear();
    selectedGender.value = '';
  }

}
