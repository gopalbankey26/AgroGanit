import 'package:agro_ganit/controllers/dashboard_controller.dart';
import 'package:agro_ganit/models/crop_model.dart';
import 'package:agro_ganit/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
class CropStatusCard extends StatelessWidget {

  const CropStatusCard({super.key,});

  @override
  Widget build(BuildContext context) {
    final DashboardController controller = Get.find<DashboardController>();

    return  Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: Colors.grey.shade400, blurRadius: 4)],
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Upcoming Crops",
                  style: TextStyle(fontWeight: FontWeight.bold)),
              TextButton(onPressed: null, child: Text("View All",style: TextStyle(color: AppColors.primary),)),
            ],
          ),
          Obx(() {
            if (controller.isLoading.value) {
              return const Center(child: CircularProgressIndicator());
            }

            if (controller.crops.isEmpty) {
              return const Center(child: Text("No crops found"));
            }

            return Column(
              children: controller.crops.map((crop) => dataCard(crop)).toList(),
            );
          }),



        ],
      ),
    );
  }


  Widget dataCard(CropModel crop) {
    final name = crop.cropName ?? "Unknown";
    final sowingDate = crop.sowingDate ?? DateTime.now();
    final days = DateTime.now().difference(sowingDate).inDays;
    final progress = days / 120; // assume 120-day season

    return Container(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          CircleAvatar(
            backgroundImage: NetworkImage(
              name.toLowerCase() == 'wheat'
                  ? "https://readdy.ai/api/search-image?query=wheat&width=40&height=40"
                  : "https://readdy.ai/api/search-image?query=crop&width=40&height=40",
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(name, style: const TextStyle(fontSize: 16)),
                    Text("Day $days",
                        style: const TextStyle(
                            fontSize: 12, color: Colors.grey)),
                  ],
                ),
                const SizedBox(height: 4),
                LinearProgressIndicator(
                  value: progress.clamp(0, 1),
                  color: const Color(0xFF2E7D32),
                  backgroundColor: Colors.grey.shade200,
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

}
