import 'package:agro_ganit/controllers/reports_controller.dart';
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:get/get.dart';

class FinancialSummaryCard extends StatelessWidget {
  const FinancialSummaryCard({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ReportsController>();

    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
             Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Financial Summary", style: TextStyle(fontWeight: FontWeight.bold)),
                Text("${controller.reportsGraphModel.value.overallChangePercent}% vs last period", style: const TextStyle(color: Colors.green)),
              ],
            ),
            const SizedBox(height: 16),
          Obx(() {
            return        Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children:  [
                Column(children: [Text('₹${controller.reportsGraphModel.value.financialSummary?.revenue?.amount}', style: const TextStyle(fontWeight: FontWeight.bold)), const Text("Revenue", style: TextStyle(color: Colors.grey)),  Text("${controller.reportsGraphModel.value.financialSummary?.revenue?.percentChange}%", style: const TextStyle(color: Colors.green))]),
                Column(children: [Text('₹${controller.reportsGraphModel.value.financialSummary?.expenses?.amount}', style: const TextStyle(fontWeight: FontWeight.bold)), const Text("Expenses", style: TextStyle(color: Colors.grey)),  Text("${controller.reportsGraphModel.value.financialSummary?.expenses?.percentChange}%", style: const TextStyle(color: Colors.red))]),
                Column(children: [Text('₹${controller.reportsGraphModel.value.financialSummary?.profit?.amount}', style: const TextStyle(fontWeight: FontWeight.bold)), const Text("Profit", style: TextStyle(color: Colors.grey)),  Text("${controller.reportsGraphModel.value.financialSummary?.profit?.percentChange}%", style: const TextStyle(color: Colors.green))]),
              ],
            );
          },),
            const SizedBox(height: 20),
            SizedBox(
              height: 180,
              child: Obx(() {
                if (controller.isLoadingGraph.value) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (controller.revenueData.isEmpty) {
                  return const Center(child: Text("No graph data available"));
                }

                return LineChart(
                  LineChartData(
                    titlesData: FlTitlesData(
                      bottomTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          getTitlesWidget: (value, meta) {
                            if (controller.revenueData.isEmpty) return const Text("");
                            // Show only up to available months
                            const months = ["Sep", "Oct", "Nov", "Dec", "Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug"];
                            if (value.toInt() >= 0 && value.toInt() < months.length) {
                              return Text(months[value.toInt()]);
                            }
                            return const Text("");
                          },
                          reservedSize: 28,
                        ),
                      ),
                      leftTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          interval: 50000,
                          getTitlesWidget: (value, meta) {
                            return Text("₹${(value / 1000).round()}k", style: const TextStyle(fontSize: 10));
                          },
                          reservedSize: 40,
                        ),
                      ),
                      rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                      topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    ),
                    gridData: const FlGridData(show: true),
                    borderData: FlBorderData(show: false),
                    lineBarsData: [
                      LineChartBarData(
                        spots: List.generate(controller.revenueData.length,
                                (i) => FlSpot(i.toDouble(), controller.revenueData[i])),
                        isCurved: true,
                        color: Colors.green,
                        barWidth: 3,
                      ),
                      LineChartBarData(
                        spots: List.generate(controller.expenseData.length,
                                (i) => FlSpot(i.toDouble(), controller.expenseData[i])),
                        isCurved: true,
                        color: Colors.red,
                        barWidth: 3,
                      ),
                      LineChartBarData(
                        spots: List.generate(controller.profitData.length,
                                (i) => FlSpot(i.toDouble(), controller.profitData[i])),
                        isCurved: true,
                        color: Colors.blue,
                        barWidth: 3,
                      ),
                    ],
                  ),
                );
              }),
            ),

          ],
        ),
      ),
    );
  }
}