import 'package:agro_ganit/models/reports_expense_category_model.dart';
import 'package:agro_ganit/models/reports_graph_model.dart';
import 'package:agro_ganit/utils/storage.dart';
import 'package:agro_ganit/widgets/reports_widgets/income_sources_model.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:agro_ganit/services/api_service.dart';
import 'package:agro_ganit/utils/api_urls.dart';
import 'package:agro_ganit/utils/snack_bar.dart';
class ReportsController extends GetxController {
  var selectedTab = 0.obs;
  @override
  void onInit() {
    super.onInit();
    fetchReportsGraph(); // Call API for graph data

    fetchIncomeSources();
    fetchExpenseCategories();
  }

  // Line chart data (Revenue, Expenses, Profit)
  final List<double> revenueData = [];
  final List<double> expenseData = [];
  final List<double> profitData = [];
  RxBool isLoadingGraph = false.obs;

  var reportsGraphModel= ReportsGraphModel().obs;


  // Income Sources


  // Expense Categories (for pie chart)
  final RxList<ReportsExpenseCategoryModel> expenseCategoryList = <ReportsExpenseCategoryModel>[].obs;
  Future<void> fetchExpenseCategories() async {
    try {
      final response = await ApiService.get(
        ApiUrls.expenseCategory, // Replace with your actual URL
        token: StorageUtil.accessToken,
      );

      if (response is List) {
        expenseCategoryList.value = response
            .map((e) => ReportsExpenseCategoryModel.fromJson(e))
            .toList();
      } else {
        SnackbarUtil.error("Error", "Invalid response format");
      }
    } catch (e) {
      SnackbarUtil.error("Error", e.toString().replaceAll("Exception: ", ""));
    }
  }
  final List<Color> defaultColors = [
    const Color(0xFF4CAF50),
    const Color(0xFF2196F3),
    const Color(0xFFFFC107),
    const Color(0xFFF44336),
    const Color(0xFF9C27B0),
    const Color(0xFF795548),
  ];

  List<Map<String, dynamic>> get expenseCategories {
    final list = <Map<String, dynamic>>[];
    for (int i = 0; i < expenseCategoryList.length; i++) {
      final model = expenseCategoryList[i];
      list.add({
        "label": model.category ?? '',
        "amount": model.amount ?? 0,
        "percent": (model.percent ?? 0).toDouble(),
        "color": defaultColors[i % defaultColors.length].value,
      });
    }
    return list;
  }

  final RxList<IncomeSourcesModel> incomeSourceList = <IncomeSourcesModel>[].obs;
  Future<void> fetchIncomeSources() async {
    try {
      final response = await ApiService.get(
        ApiUrls.incomeSources, // Replace with actual API URL
        token: StorageUtil.accessToken,
      );

      if (response is List) {
        incomeSourceList.value = response
            .map((e) => IncomeSourcesModel.fromJson(e))
            .toList();
      } else {
        SnackbarUtil.error("Error", "Unexpected response format.");
      }
    } catch (e) {
      SnackbarUtil.error("Error", e.toString().replaceAll("Exception: ", ""));
    }
  }


  // Fetch Reports Graph Data
  Future<void> fetchReportsGraph() async {
    try {
      isLoadingGraph.value = true;
      final response = await ApiService.get(
        ApiUrls.reportsGraph, // Add proper URL in ApiUrls
        token: StorageUtil.accessToken,
      );

      if (response is Map<String, dynamic>) {
         reportsGraphModel.value = ReportsGraphModel.fromJson(response);

        revenueData.clear();
        expenseData.clear();
        profitData.clear();

        if (reportsGraphModel.value.graphData != null) {
          for (var data in reportsGraphModel.value.graphData!) {
            revenueData.add((data.revenue ?? 0).toDouble());
            expenseData.add((data.expenses ?? 0).toDouble());
            profitData.add((data.profit ?? 0).toDouble());
          }
        }
        update();
      } else {
        SnackbarUtil.error("Error", "Invalid response format for graph data.");
      }
    } catch (e) {
      SnackbarUtil.error("Error", e.toString().replaceAll("Exception: ", ""));
    } finally {
      isLoadingGraph.value = false;
    }
  }


}