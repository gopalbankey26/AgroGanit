import 'package:agro_ganit/controllers/cropwise_pl_controller.dart';
import 'package:agro_ganit/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CropwisePLView extends StatelessWidget {
  const CropwisePLView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<CropwisePLController>(
      init: CropwisePLController(),
      builder: (controller) {
        if (controller.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.cropList.isEmpty) {
          return const Center(child: Text("No crop data available."));
        }

        return ListView(
          padding: const EdgeInsets.all(12),
          children: controller.cropList.map((crop) {
            final isExpanded = controller.expandedCrop == crop.cropName;

            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ListTile(
                    leading: const Icon(Icons.agriculture_rounded),
                    title: Text(crop.cropName ?? '', style: const TextStyle(fontWeight: FontWeight.w500)),
                    subtitle: Text(crop.fieldSize ?? ''),
                    trailing: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: (crop.profit ?? 0) > 0 ? Colors.green.shade50 : Colors.orange.shade50,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        (crop.profit ?? 0) > 0 ? "Profitable" : "Break-even",
                        style: TextStyle(
                          fontSize: 12,
                          color: (crop.profit ?? 0) > 0 ? Colors.green : Colors.orange,
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 6),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _metric("Investment", crop.investment ?? 0),
                        _metric("Revenue", crop.revenue ?? 0),
                        _metric("Profit", crop.profit ?? 0, green: true),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("ROI ${crop.roi ?? 0}%", style: const TextStyle(color: Colors.green)),
                        if (!isExpanded)
                          TextButton(
                            onPressed: () => controller.toggleExpanded(crop.cropName),
                            child: const Row(
                              children: [
                                Text("View Details", style: TextStyle(color: AppColors.primary)),
                                Icon(Icons.arrow_forward_ios_rounded, size: 15, color: AppColors.primary),
                              ],
                            ),
                          ),
                      ],
                    ),
                  ),

                  if (isExpanded) ...[
                    const Divider(),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text("Field", style: TextStyle(fontWeight: FontWeight.bold)),
                          const SizedBox(height: 6),
                          Row(
                            children: [
                              const Text("Field Name: ", style: TextStyle(color: Colors.grey)),
                              Text(crop.fieldName ?? '', style: const TextStyle(fontWeight: FontWeight.w500)),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Row(
                            children: [
                              const Text("Crop Type: ", style: TextStyle(color: Colors.grey)),
                              Text(crop.cropType ?? '', style: const TextStyle(fontWeight: FontWeight.w500)),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Align(
                            alignment: Alignment.center,
                            child: TextButton(
                              onPressed: () => controller.toggleExpanded(null),
                              child: const Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.keyboard_arrow_up_outlined, color: Colors.grey),
                                  Text("Close Details", style: TextStyle(color: Colors.grey)),
                                ],
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  ]
                ],
              ),
            );
          }).toList(),
        );
      },
    );
  }

  Widget _metric(String title, int amount, {bool green = false}) {
    return Container(
      width: 100,
      height: 70,
      decoration: BoxDecoration(
        color: AppColors.primary.withOpacity(.1),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(title, style: const TextStyle(color: Colors.grey)),
            Text("₹$amount", style: TextStyle(fontWeight: FontWeight.bold, color: green ? Colors.green : null)),
          ],
        ),
      ),
    );
  }
}



// class CropwisePLController extends GetxController {
//   List<Map<String, dynamic>> cropList = [
//     {
//       "name": "Wheat",
//       "icon": "assets/wheat.png",
//       "area": 5,
//       "investment": 28500,
//       "revenue": 42000,
//       "profit": 13500,
//       "roi": 47,
//       "status": "Profitable",
//       "costs": [
//         {"label": "Seeds", "amount": 5200, "icon": Icons.circle, "color": Colors.blue},
//         {"label": "Fertilizers", "amount": 7800, "icon": Icons.science, "color": Colors.green},
//         {"label": "Labor", "amount": 9500, "icon": Icons.accessibility_new, "color": Colors.amber},
//         {"label": "Equipment", "amount": 4200, "icon": Icons.handyman, "color": Colors.deepPurple},
//         {"label": "Transportation", "amount": 1800, "icon": Icons.local_shipping, "color": Colors.red},
//       ],
//       "yield": "21 quintals/acre",
//       "marketPrice": 2000,
//     },
//     {
//       "name": "Rice",
//       "icon": "assets/rice.png",
//       "area": 3,
//       "investment": 18200,
//       "revenue": 31500,
//       "profit": 13300,
//       "roi": 73,
//       "status": "Profitable",
//       "costs": [],
//       "yield": "18 quintals/acre",
//       "marketPrice": 1900,
//     },
//     {
//       "name": "Potato",
//       "icon": "assets/potato.png",
//       "area": 2,
//       "investment": 11750,
//       "revenue": 11750,
//       "profit": 0,
//       "roi": 0,
//       "status": "Break-even",
//       "costs": [],
//       "yield": "10 quintals/acre",
//       "marketPrice": 800,
//     }
//   ];
//
//   String? expandedCrop;
//
//   void toggleExpanded(String? cropName) {
//     expandedCrop = expandedCrop == cropName ? null : cropName;
//     update();
//   }
// }