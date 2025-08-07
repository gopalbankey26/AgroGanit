import 'package:agro_ganit/controllers/reports_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class IncomeSourcesCard extends StatelessWidget {
  const IncomeSourcesCard({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ReportsController>();

    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Income Sources",
                style: TextStyle(fontWeight: FontWeight.bold)),
            Obx(
              () {
                return ListView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: controller.incomeSourceList.length,
                  itemBuilder: (context, index) {
                    var item = controller.incomeSourceList[index];
                    return ListTile(
                      // leading: Icon(Icons.shopping_cart, color: Colors.green),
                      title: Text(item.source ?? ''),
                      subtitle: Text(
                        item.productName ?? 'No Data',
                        style: const TextStyle(color: Colors.grey),
                      ),
                      trailing: Text(
                          "₹${item.amount ?? '0'}\n${item.percent ?? '0'}",
                          textAlign: TextAlign.right,
                          style: TextStyle(fontWeight: FontWeight.bold)),
                    );
                  },
                );
              },
            )
          ],
        ),
      ),
    );
  }
}
