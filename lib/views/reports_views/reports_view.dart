import 'package:agro_ganit/controllers/reports_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'overall_pl_view.dart';
import 'cropwise_pl_view.dart';

class ReportsView extends StatelessWidget {
  final ReportsController controller = Get.put(ReportsController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F9F9),
      appBar: AppBar(
        backgroundColor: const Color(0xFF2E7D32),
        elevation: 0,
        title: const Text("Reports", style: TextStyle(color: Colors.white)),
        leading: const Icon(Icons.arrow_back, color: Colors.white),
        actions: const [
          Icon(Icons.download_outlined, color: Colors.white),
          SizedBox(width: 10),
          Icon(Icons.share_outlined, color: Colors.white),
          SizedBox(width: 10),
        ],
      ),
      body: Column(
        children: [
          Container(
            color: const Color(0xFF2E7D32),
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Reports & Analytics", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text("This Month", style: TextStyle(fontSize: 13)),
                )
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.all(12),
            color: const Color(0xFFF9F9F9),
            child: Obx(() => Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ChoiceChip(
                  label: const Text("Overall P&L"),
                  selected: controller.selectedTab.value == 0,
                  onSelected: (_) => controller.selectedTab.value = 0,
                  selectedColor: const Color(0xFF2E7D32),
                  labelStyle: TextStyle(color: controller.selectedTab.value == 0 ? Colors.white : Colors.black),
                ),
                const SizedBox(width: 10),
                ChoiceChip(
                  label: const Text("Crop-wise P&L"),
                  selected: controller.selectedTab.value == 1,
                  onSelected: (_) => controller.selectedTab.value = 1,
                  selectedColor: const Color(0xFF2E7D32),
                  labelStyle: TextStyle(color: controller.selectedTab.value == 1 ? Colors.white : Colors.black),
                ),
              ],
            )),
          ),
          Expanded(
            child: Obx(() => controller.selectedTab.value == 0
                ? const OverallPLView()
                : const CropwisePLView()),
          )
        ],
      ),
    );
  }
}