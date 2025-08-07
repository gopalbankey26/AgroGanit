import 'package:agro_ganit/controllers/plans_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PlanCard extends StatelessWidget {
  final Map<String, dynamic> plan;

  const PlanCard({super.key, required this.plan});

  @override
  Widget build(BuildContext context) {
    final controller= Get.find<PlansController>();
    return Card(
      elevation: plan['highlight'] ? 4 : 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(plan['title'], style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                if (plan['highlight'])
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.orange.shade100,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text("Recommended", style: TextStyle(fontSize: 12, color: Colors.orange)),
                  )
              ],
            ),
            const SizedBox(height: 12),
            Text(plan['price'], style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            ...plan['features'].map<Widget>((item) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 2),
                child: Row(
                  children: [
                    Icon(
                      item['available'] ? Icons.check_circle : Icons.cancel,
                      color: item['available'] ? Colors.green : Colors.red,
                      size: 18,
                    ),
                    const SizedBox(width: 8),
                    Text(item['label']),
                  ],
                ),
              );
            }).toList(),
            const SizedBox(height: 12),
    Obx(() {
      return     controller.isLoading.value ? const Center(child: CircularProgressIndicator()) :    Center(
        child: ElevatedButton(
          onPressed: () {
            controller.createPayment(plan['id']);

          },
          style: ElevatedButton.styleFrom(
            backgroundColor: plan['highlight'] ? Colors.green : Colors.grey.shade300,
            foregroundColor: plan['highlight'] ? Colors.white : Colors.black,
          ),
          child: const Text("Choose Plan"),
        ),
      );
    },)
          ],
        ),
      ),
    );
  }
}