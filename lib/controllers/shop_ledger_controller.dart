import 'package:agro_ganit/models/expense_model.dart';
import 'package:agro_ganit/models/shop_model.dart';
import 'package:agro_ganit/services/api_service.dart';
import 'package:agro_ganit/utils/api_urls.dart';
import 'package:agro_ganit/utils/snack_bar.dart';
import 'package:agro_ganit/utils/storage.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_rx/get_rx.dart';
import 'package:get_storage/get_storage.dart';

class ShopLedgerController extends GetxController {



  // controller variables
  final isLoading = false.obs;
  final Rx<ShopModel?> selectedShop = Rx<ShopModel?>(null);
  final shopList = <ShopModel>[].obs;

  final expenseData = ExpenseModel().obs; // <- already there

  List<Bills> get bills => expenseData.value.bills ?? [];

  String get totalAmount => expenseData.value.totalAmount?.toString() ?? "0";
  String get totalPaid => expenseData.value.totalPaid?.toString() ?? "0";
  String get totalDue => expenseData.value.totalDue?.toString() ?? "0";
  RxString lastTransactionDate = ''.obs;


  DateTime? sowingDate;


  final TextEditingController nameController = TextEditingController();
  final TextEditingController typeController = TextEditingController();
  final TextEditingController mobileController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController notesController = TextEditingController();
  final TextEditingController ownerNameController = TextEditingController();






  @override
  void onInit() {
    // TODO: implement onInit
    fetchShops();
    fetchExpenses();
    super.onInit();
  }

  Future<void> fetchShops() async {
    try {
      isLoading.value = true;

      final response = await ApiService.get(
        ApiUrls.shopList, // Ensure this is defined in your API URL constants
        token: StorageUtil.accessToken,
      );

      if (response is List) {
        shopList.value = response.map((e) => ShopModel.fromJson(e)).toList();
      } else {
        SnackbarUtil.error("Error", "Unexpected response format.");
      }

      isLoading.value = false;
    } catch (e) {
      isLoading.value = false;
      SnackbarUtil.error("Error", e.toString().replaceAll("Exception: ", ""));
    }
  }

  Future<void> fetchExpenses() async {
    try {
      isLoading.value = true;
      final response = await ApiService.get(
        ApiUrls.expenseLedgerAll,
        token: StorageUtil.accessToken,
      );

      expenseData.value = ExpenseModel.fromJson(response);

      lastTransactionDate.value =
          expenseData.value.lastTransaction ?? 'No Record';

      isLoading.value = false;
    } catch (e) {
      isLoading.value = false;
      SnackbarUtil.error("Error", e.toString().replaceAll("Exception: ", ""));
    }
  }



  void setSowingDate(DateTime date) {
    sowingDate = date;
    update();
  }

  Future<void> addShop() async {
    final data = {
      "name": nameController.text.trim(),
      "owner_name": ownerNameController.text.trim(),
      "shop_type": typeController.text.trim(),
      "mobile_number": mobileController.text.trim(),
      "address": addressController.text.trim(),
      "note": notesController.text.trim(),
    };

    try {
      isLoading.value = true;

      final response = await ApiService.post(
        ApiUrls.addShop,
        data,
        token: StorageUtil.accessToken,
      );

      isLoading.value = false;

      final message = response['message'] ?? "Shop added successfully";
      SnackbarUtil.success("Success", message);

      clearForm();
      Navigator.pop(Get.context!);

    } catch (e) {
      isLoading.value = false;
      SnackbarUtil.error("Error", e.toString().replaceAll("Exception: ", ""));
    }
  }

  void clearForm() {
    nameController.clear();
    ownerNameController.clear();
    typeController.clear();
    mobileController.clear();
    addressController.clear();
    notesController.clear();
  }


}
