import 'dart:io';

import 'package:agro_ganit/services/api_service.dart';
import 'package:agro_ganit/utils/api_urls.dart';
import 'package:agro_ganit/utils/snack_bar.dart';
import 'package:agro_ganit/utils/storage.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
class SaleController extends GetxController {
  String saleType = 'Quick Sale';
  File? receipt;

  var isLoading=false.obs;

  List<CropEntry> cropList = [CropEntry()];
  String? vehicleType;
  String vehicleNumber = '';
  double transportCost = 0;
  double loadingCost = 0;

  String buyerName = '', contact = '', market = '';
  String paymentMethod = 'Cash';
  String paymentNotes = '';

  DateTime? saleDate;
  String notes = '';
  final amountController = TextEditingController();

  void addCrop() {
    cropList.add(CropEntry());
    update();
  }

  void pickReceipt() async {
    final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (picked != null) {
      receipt = File(picked.path);
      update();
    }
  }

  double get totalWeight => cropList.fold(0, (sum, e) => sum + e.totalWeight);
  double get saleAmount => cropList.fold(0, (sum, e) => sum + e.totalAmount);
  double get totalExpense => transportCost + loadingCost;
  double get netIncome => saleAmount - totalExpense;


  void setSaleType(String type) {
    saleType = type;
    update();
  }

  Future<void> addQuickSale() async {
    if (amountController.text.trim().isEmpty) {
      SnackbarUtil.error("Error", "Please enter amount");
      return;
    }

    final data = {
      "amount": amountController.text.trim(),
      "note": paymentNotes,
    };

    try {
      isLoading.value = true;

      final response = await ApiService.post(
        ApiUrls.addQuickSale,
        data,
        token: StorageUtil.accessToken,
      );

      isLoading.value = false;

      final message = response['message'] ?? "Quick sale added successfully";
      SnackbarUtil.success("Success", message);

      Navigator.pop(Get.context!);
      clearForm(); // Clear input fields if needed

    } catch (e) {
      isLoading.value = false;
      SnackbarUtil.error("Error", e.toString().replaceAll("Exception: ", ""));
    }
  }

  void clearForm() {
    amountController.clear();
    paymentNotes='';
  }

  Future<void> addDetailedSale() async {
    if (cropList.isEmpty || cropList.any((crop) =>
    crop.crop == null ||
        crop.bags <= 0 ||
        crop.weightPerBag <= 0 ||
        crop.ratePerKg <= 0)) {
      SnackbarUtil.error("Error", "Please enter valid crop details");
      return;
    }

    if (vehicleType == null || vehicleNumber.isEmpty) {
      SnackbarUtil.error("Error", "Please enter transport details");
      return;
    }

    if (buyerName.isEmpty || contact.isEmpty || market.isEmpty) {
      SnackbarUtil.error("Error", "Please enter buyer details");
      return;
    }

    final data = {
      "sale_date": saleDate?.toIso8601String().split('T').first ?? DateTime.now().toIso8601String().split('T').first,
      "crops": cropList.map((e) => {
        "crop_name": e.crop,
        "bags": e.bags,
        "weight_per_bag": e.weightPerBag,
        "total_weight": e.totalWeight,
        "rate_per_kg": e.ratePerKg,
        "total_amount": e.totalAmount,
      }).toList(),
      "transport_details": {
        "vehicle_type": vehicleType,
        "vehicle_number": vehicleNumber,
        "driver_name": "", // You can add driver input fields if needed
        "driver_mobile": "",
        "transport_cost": transportCost,
        "loading_unloading_cost": loadingCost
      },
      "buyer_details": {
        "buyer_name": buyerName,
        "buyer_mobile": contact,
        "market_location": market
      },
      "payment_details": {
        "payment_method": paymentMethod,
        "payment_note": paymentNotes
      },
      "total_sale_amount": saleAmount,
      "note": notes
    };

    try {
      isLoading.value = true;

      final response = await ApiService.post(
        ApiUrls.addDetailedSale,
        data,
        token: StorageUtil.accessToken,
      );

      isLoading.value = false;

      final message = response['message'] ?? "Detailed sale added successfully";
      SnackbarUtil.success("Success", message);

      Navigator.pop(Get.context!);
      clearForm();

    } catch (e) {
      isLoading.value = false;
      SnackbarUtil.error("Error", e.toString().replaceAll("Exception: ", ""));
    }
  }

  clearDetailedSale()
  {
      amountController.clear();
      paymentNotes = '';
      vehicleType = null;
      vehicleNumber = '';
      transportCost = 0;
      loadingCost = 0;
      buyerName = '';
      contact = '';
      market = '';
      paymentMethod = 'Cash';
      saleDate = null;
      notes = '';
      cropList = [CropEntry()];
      receipt = null;
      update();

  }




}
class CropEntry {
  String? crop;
  int bags = 0;
  double weightPerBag = 0;
  double ratePerKg = 0;

  double get totalWeight => bags * weightPerBag;
  double get totalAmount => totalWeight * ratePerKg;
}