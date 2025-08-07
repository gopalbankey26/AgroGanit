import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/plans_controller.dart';
import '../../utils/common_app_bar.dart';
import '../../widgets/plans_widgets/plan_card.dart';

class PlansView extends StatelessWidget {
  final PlansController controller = Get.put(PlansController());

  PlansView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CommonAppBar(title: "Choose Plan"),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              const Text(
                "Choose the Right Plan for Your Farm अपने खेत के लिए सही योजना चुनें",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 10),
              const Text(
                "Access smart tools, expert advice, and crop tracking — all in one place\nस्मार्ट टूल्स, विशेषज्ञ सलाह और फसल ट्रैकिंग - सब एक ही जगह पर",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 24),
              ...controller.plans.map((plan) {
                // split features string into list
                final featuresList =
                    plan.features?.split(",").map((e) => e.trim()).toList() ??
                        [];

                return Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: PlanCard(
                    plan: {
                      "id" :plan.id,
                      "title": "${plan.name} योजना",
                      "price": "₹${plan.price} /${plan.duration}",
                      "features": [
                        // convert each as available true
                        ...featuresList
                            .map((f) => {"label": f, "available": true}),
                        {
                          "label": "Up to ${plan.deviceLimit} devices",
                          "available": true
                        },
                      ],
                      "highlight": plan.id == 2,
                    },
                  ),
                );
              })
            ],
          ),
        );
      }),
    );
  }
}
