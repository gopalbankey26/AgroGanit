import 'package:agro_ganit/controllers/reports_controller.dart';
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:get/get.dart';

class ExpenseChartCard extends StatelessWidget {
  const ExpenseChartCard({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ReportsController>();

    return Obx(() {
      final items = controller.expenseCategories;
      if (items.isEmpty) {
        return const Center(child: CircularProgressIndicator());
      }

      return Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Expense Categories", style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              SizedBox(
                height: 150,
                child: PieChart(
                  PieChartData(
                    sections: items.map((e) {
                      return PieChartSectionData(
                        value: e['percent'],
                        title: "",
                        color: Color(e['color']),
                        radius: 40,
                      );
                    }).toList(),
                    sectionsSpace: 2,
                    centerSpaceRadius: 30,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: items.map((e) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.circle, color: Color(e['color']), size: 12),
                            const SizedBox(width: 6),
                            Text("${e['label']}"),
                          ],
                        ),
                        SizedBox(
                            width:80,
                            child: Text("₹${e['amount']}\n(${e['percent'].toStringAsFixed(0)}%)",textAlign: TextAlign.start,)),
                      ],
                    ),
                  );
                }).toList(),
              )
            ],
          ),
        ),
      );
    });

  }
}