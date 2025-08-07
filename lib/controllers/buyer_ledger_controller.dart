
import 'package:agro_ganit/models/crop_buyer_summary.dart';
import 'package:agro_ganit/models/crop_buyer_transaction_model.dart';
import 'package:agro_ganit/models/crop_transaction_model.dart';
import 'package:agro_ganit/services/api_service.dart';
import 'package:agro_ganit/utils/api_urls.dart';
import 'package:agro_ganit/utils/snack_bar.dart';
import 'package:agro_ganit/utils/storage.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BuyerLedgerController extends GetxController {
  var selectedBuyer = ''.obs;
  var totalSaleValue = 56750.obs;
  var totalReceived = 42500.obs;
  var remainingDue = 14250.obs;
  var lastSaleDate = '05 Jun 2025'.obs;
  var summary = CropBuyerSummaryModel().obs;

  @override
  void onInit() {
    super.onInit();
    fetchBuyerLedgerTransactions();
    fetchLedgerSummary();
    fetchTransactions();
  }

  var filters = {
    'crop': 'All Crops',
    'duration': 'All Time',
    'view': 'Today',
  }.obs;

  var ledgerEntries = [
    {'date': 'Today, 10:30 AM', 'crop': 'Wheat', 'bags': '15 bags × 50kg', 'rate': '₹24/kg', 'amount': 18000, 'status': 'Paid'},
    {'date': 'Yesterday, 2:15 PM', 'crop': 'Rice', 'bags': '10 bags × 25kg', 'rate': '₹32/kg', 'amount': 8000, 'status': 'Partial'},
    {'date': '04 Jun, 4:45 PM', 'crop': 'Soybean', 'bags': '8 bags × 50kg', 'rate': '₹45/kg', 'amount': 18000, 'status': 'Due'},
  ];

  void updateFilter(String key, String value) {
    filters[key] = value;
    filters.refresh();
  }


  final TextEditingController nameCtrl = TextEditingController();
  final TextEditingController mobileCtrl = TextEditingController();
  final TextEditingController marketCtrl = TextEditingController();
  final TextEditingController notesCtrl = TextEditingController();
  final isLoading = false.obs;

  Future<void> addBuyer() async {
    final name = nameCtrl.text.trim();
    final mobile = mobileCtrl.text.trim();
    final market = marketCtrl.text.trim();
    final note = notesCtrl.text.trim();

    if (name.isEmpty || mobile.isEmpty || market.isEmpty) {
      Get.snackbar("Validation Error", "Please fill all required fields");
      return;
    }

    final data = {
      "name": name,
      "mobile": mobile,
      "market_location": market,
      "note": note,
    };

    try {
      isLoading.value = true;

      final response = await ApiService.post(
        ApiUrls.addBuyer, // Replace with actual endpoint
        data,
        token: StorageUtil.accessToken,
      );

      isLoading.value = false;

      final message = response['message'] ?? "Buyer added successfully";
      Get.back(); // Close dialog/form
      Get.snackbar("Success", message);

      // Optional: clear fields
      nameCtrl.clear();
      mobileCtrl.clear();
      marketCtrl.clear();
      notesCtrl.clear();
    } catch (e) {
      isLoading.value = false;
      Get.snackbar("Error", e.toString().replaceAll("Exception: ", ""));
    }
  }

  var buyerLedgerTransactions = <CropBuyerTransactionModel>[].obs;

  Future<void> fetchBuyerLedgerTransactions() async {
    try {
      isLoading.value = true;

      final response = await ApiService.get(
        ApiUrls.buyerLedgerTransaction,
        token: StorageUtil.accessToken,
      );

      if (response != null && response is List) {
        buyerLedgerTransactions.value =
            response.map((e) => CropBuyerTransactionModel.fromJson(e)).toList();
      } else {
        SnackbarUtil.error("Error", "Unexpected response format");
      }
    } catch (e) {
      SnackbarUtil.error("Error", e.toString().replaceAll("Exception: ", ""));
    } finally {
      isLoading.value = false;
    }
  }


  Future<void> fetchLedgerSummary() async {
    try {
      isLoading.value = true;

      final response = await ApiService.get(
        ApiUrls.buyerLedgerSummary,  // Add this URL in your ApiUrls file
        token: StorageUtil.accessToken,
      );

      if (response != null && response is Map<String, dynamic>) {
        summary.value = CropBuyerSummaryModel.fromJson(response);
      } else {
        SnackbarUtil.error("Error", "Unexpected response format");
      }
    } catch (e) {
      SnackbarUtil.error("Error", e.toString().replaceAll("Exception: ", ""));
    } finally {
      isLoading.value = false;
    }
  }
  var ledgerTransactions = CropTransactionModel().obs;

  Future<void> fetchTransactions() async {
    try {
      isLoading.value = true;

      final response = await ApiService.get(
        ApiUrls.buyerTransaction,
        token: StorageUtil.accessToken,
      );

      if (response != null && response is Map<String, dynamic>) {
        ledgerTransactions.value = CropTransactionModel.fromJson(response);
      } else {
        SnackbarUtil.error("Error", "Unexpected response format");
      }
    } catch (e) {
      SnackbarUtil.error("Error", e.toString().replaceAll("Exception: ", ""));
    } finally {
      isLoading.value = false;
    }
  }


}
