import 'dart:io';
import 'package:agro_ganit/services/api_service.dart';
import 'package:agro_ganit/utils/api_urls.dart';
import 'package:agro_ganit/utils/snack_bar.dart';
import 'package:agro_ganit/utils/storage.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';

class AddExpenseController extends GetxController {
  final selectedCrop = ''.obs;
  final selectedCategory = ''.obs;
  final paymentType = ''.obs;
  final paymentMethod = ''.obs;
  final amountController = TextEditingController();
  final shopNameController = TextEditingController();
  final notesController = TextEditingController();
  final dateController = TextEditingController();
  final billPhoto = Rx<XFile?>(null);
  var isLoading = false.obs;

  // dynamic category fields as controllers
  final labourNameController = TextEditingController();
  final workDescriptionController = TextEditingController();
  final dailyWageController = TextEditingController();

  final seedNameController = TextEditingController();

  final equipmentNameController = TextEditingController();
  final equipmentTypeController = TextEditingController();
  final vendorNameController = TextEditingController();


  Rxn<DateTime> expenseDate = Rxn<DateTime>();

  void pickExpenseDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: expenseDate.value ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      expenseDate.value = picked;
      update();
    }
  }

  void pickBillPhoto() async {
    final picker = ImagePicker();
    final XFile? picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked != null) billPhoto.value = picked;
  }

  void clearPhoto() => billPhoto.value = null;

  Future<void> saveExpense() async {
    if (selectedCrop.value.isEmpty) {
      SnackbarUtil.error("Error", "Please select a crop");
      return;
    }
    if (selectedCategory.value.isEmpty) {
      SnackbarUtil.error("Error", "Please select an expense category");
      return;
    }
    if (amountController.text.trim().isEmpty) {
      SnackbarUtil.error("Error", "Please enter amount");
      return;
    }
    if (expenseDate == null) {
      SnackbarUtil.error("Error", "Please select date");
      return;
    }

    final token = StorageUtil.accessToken;

    Map<String, dynamic> data = {};

    switch (selectedCategory.value) {
      case "labour":
        if (labourNameController.text.trim().isEmpty) {
          SnackbarUtil.error("Error", "Enter labour name");
          return;
        }
        if (workDescriptionController.text.trim().isEmpty) {
          SnackbarUtil.error("Error", "Enter work description");
          return;
        }
        if (dailyWageController.text.trim().isEmpty) {
          SnackbarUtil.error("Error", "Enter daily wage");
          return;
        }
        data = {
          "crop": selectedCrop.value,
          "expense_type": "labour",
          "date": DateFormat('yyyy-MM-dd').format(expenseDate.value!),
          "paying_amount": double.tryParse(amountController.text.trim()) ?? 0,
          // "payment_type": 'credit',
          "payment_type": paymentType.value ==  'नियमित (Regular)' ? 'regular' : 'advance',
          "payment_method": paymentMethod.value == 'नकद (Cash)' ? 'cash' :  paymentMethod.value == 'UPI' ? 'upi'  : 'bank',
          "note": notesController.text.trim(),
          "labour_name": labourNameController.text.trim(),
          "work_description": workDescriptionController.text.trim(),
          "daily_wage": double.tryParse(dailyWageController.text.trim()) ?? 0,
        };
        break;

      case "fertilizer":
        data = {
          "crop": selectedCrop.value,
          "expense_type": "fertilizer",
          "date": DateFormat('yyyy-MM-dd').format(expenseDate.value!),
          "paying_amount": double.tryParse(amountController.text.trim()) ?? 0,
          // "payment_type": 'credit',
          "payment_type": paymentType.value ==  'नियमित (Regular)' ? 'regular' : 'advance',
          "payment_method": paymentMethod.value == 'नकद (Cash)' ? 'cash' :  paymentMethod.value == 'UPI' ? 'upi'  : 'bank',
          "note": notesController.text.trim(),
          "shop":1
        };
        break;

      case "seeds":
        if (seedNameController.text.trim().isEmpty) {
          SnackbarUtil.error("Error", "Enter seed name");
          return;
        }
        data = {
          "crop": selectedCrop.value,
          "expense_type": "seed",
          "date": DateFormat('yyyy-MM-dd').format(expenseDate.value!),
          "paying_amount": double.tryParse(amountController.text.trim()) ?? 0,
          // "payment_type": 'credit',
          "payment_type": paymentType.value ==  'नियमित (Regular)' ? 'regular' : 'advance',
          "payment_method": paymentMethod.value == 'नकद (Cash)' ? 'cash' :  paymentMethod.value == 'UPI' ? 'upi'  : 'bank',
          "note": notesController.text.trim(),
          "seed_name": seedNameController.text.trim(),
        };
        break;

      case "equipment":
        if (equipmentNameController.text.trim().isEmpty) {
          SnackbarUtil.error("Error", "Enter equipment name");
          return;
        }
        if (equipmentTypeController.text.trim().isEmpty) {
          SnackbarUtil.error("Error", "Enter equipment type");
          return;
        }
        if (vendorNameController.text.trim().isEmpty) {
          SnackbarUtil.error("Error", "Enter vendor name");
          return;
        }
        data = {
          "crop": selectedCrop.value,
          "expense_type": "equipment",
          "date": DateFormat('yyyy-MM-dd').format(expenseDate.value!),
          "paying_amount": double.tryParse(amountController.text.trim()) ?? 0,
          // "payment_type": 'credit',
          "payment_type": paymentType.value ==  'नियमित (Regular)' ? 'regular' : 'advance',
          "payment_method": paymentMethod.value == 'नकद (Cash)' ? 'cash' :  paymentMethod.value == 'UPI' ? 'upi'  : 'bank',
          "note": notesController.text.trim(),
          "equipment_name": equipmentNameController.text.trim(),
          "equipment_type": equipmentTypeController.text.trim(),
          "vendor_name": vendorNameController.text.trim(),
        };
        break;

      default:
        SnackbarUtil.error("Error", "Invalid category");
        return;
    }

    try {
      isLoading.value = true;
      if (billPhoto.value != null) {
        await ApiService.postMultipart(
          ApiUrls.addExpense,
          data,
          files: {"bill_photo": File(billPhoto.value!.path)},
          token: token,
        );
      } else {
        await ApiService.post(ApiUrls.addExpense, data, token: token);
      }
      isLoading.value = false;
      SnackbarUtil.success("Success", "Expense saved successfully");
      clearForm();
    } catch (e) {
      isLoading.value = false;
      SnackbarUtil.error("Error", e.toString().replaceAll("Exception: ", ""));
    }
  }

  void clearForm() {
    selectedCrop.value = "";
    selectedCategory.value = "";
    paymentType.value = "";
    paymentMethod.value = "";
    amountController.clear();
    shopNameController.clear();
    notesController.clear();
    billPhoto.value = null;
    expenseDate.value = null;
    labourNameController.clear();
    dateController.clear();
    workDescriptionController.clear();
    dailyWageController.clear();
    seedNameController.clear();
    equipmentNameController.clear();
    equipmentTypeController.clear();
    vendorNameController.clear();
  }

  @override
  void onClose() {
    amountController.dispose();
    shopNameController.dispose();
    notesController.dispose();
    labourNameController.dispose();
    workDescriptionController.dispose();
    dailyWageController.dispose();
    seedNameController.dispose();
    equipmentNameController.dispose();
    equipmentTypeController.dispose();
    vendorNameController.dispose();
    super.onClose();
  }
}
