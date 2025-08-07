
import 'package:agro_ganit/controllers/buyer_ledger_controller.dart';
import 'package:agro_ganit/utils/app_colors.dart';
import 'package:agro_ganit/utils/common_app_bar.dart';
import 'package:agro_ganit/views/add_buyer_form.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CropBuyerLedgerPage extends StatelessWidget {
  final controller = Get.put(BuyerLedgerController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CommonAppBar(title: 'Crop Buyer Ledger',),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(children: [
          // ✅ Daily Transactions Section (Static)
          const Align(
            alignment: Alignment.centerLeft,
            child: Text("Daily Transactions", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          ),

          Obx(() {
            if (controller.isLoading.value) {
              return const Center(child: CircularProgressIndicator());
            }

            if (controller.buyerLedgerTransactions.isEmpty) {
              return const Center(child: Text("No transactions found"));
            }

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: controller.buyerLedgerTransactions.map((day) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Date label
                    Text(
                      day.label ?? day.date ?? "",
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 6),

                    // Transactions for each date
                    ...?day.transactions?.map((txn) {
                      IconData icon;
                      Color bgColor;
                      Color iconColor;

                      if (txn.type == "sold") {
                        icon = Icons.storefront;
                        bgColor = Colors.blue.shade100;
                        iconColor = Colors.blue;
                      } else {
                        icon = Icons.currency_rupee_rounded;
                        bgColor = Colors.green.shade100;
                        iconColor = Colors.green;
                      }

                      return _buildTransactionTile(
                        icon,
                        txn.title ?? "",
                        txn.subtitle ?? "",
                        txn.time ?? "",
                        bgColor,
                        iconColor,
                      );
                    }).toList(),
                    const SizedBox(height: 16),
                  ],
                );
              }).toList(),
            );
          }),
          Row(children: [
            Expanded(child: Obx(() => DropdownButton<String>(
              style: const TextStyle(fontSize: 12,color: Colors.black),
              borderRadius: BorderRadius.circular(16),


              value: controller.selectedBuyer.value.isEmpty ? null : controller.selectedBuyer.value,
              hint: const Text("Select Buyer"),
              onChanged: (val) => controller.selectedBuyer.value = val ?? '',
              items: ['Rajesh Kumar - Wheat Market'].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
            ))),
            const SizedBox(width: 10),
            ElevatedButton(onPressed: () {
              Get.dialog(AddBuyerForm());

            }, style: ElevatedButton.styleFrom(backgroundColor:AppColors.primary), child: const Text("+ Add Buyer",style: TextStyle(color: AppColors.white),)),
          ]),
          const SizedBox(height: 20),
          Obx(() {
            final data = controller.summary.value;
            return Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _summary("Total Sale Value", "₹ ${data.totalSaleValue ?? 0}"),
                _summary("Total Received", "₹ ${data.totalReceived ?? 0}", color: Colors.green),
              ],
            );
          }),

          const SizedBox(height: 20),

          Obx(() {
            final data = controller.summary.value;
            return Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _summary("Remaining Due", "₹ ${data.totalDue ?? 0}", color: Colors.red),
                _summary("Last Sale Date", data.lastSaleDate ?? "-"),
              ],
            );
          }),

          const SizedBox(height: 20),



          Row(children: [
            _filterDropdown("All Crops", (val) => controller.updateFilter('crop', val)),
            const SizedBox(width: 10),
            _filterDropdown("All Time", (val) => controller.updateFilter('duration', val)),
            const SizedBox(width: 10),
            ElevatedButton.icon(onPressed: () {}, icon: const Icon(Icons.download,color: AppColors.primary,), label: const Text("Export",style: TextStyle(color: AppColors.primary,),),),
          ]),
          const SizedBox(height: 16),
          Obx(() => Row(
            children: ['Today', 'Week', 'Month'].map((view) {
              final selected = controller.filters['view'] == view;
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: ChoiceChip(
                  label: Text(view,style: TextStyle(color: selected ?  Colors.white :Colors.black),),
                  selected: selected,
                  onSelected: (_) => controller.updateFilter('view', view),
                  selectedColor:  AppColors.primary,
                ),
              );
            }).toList(),
          )),
          const SizedBox(height: 16),
          Obx(() {
            final transactions = controller.ledgerTransactions.value.transactions ?? [];

            if (transactions.isEmpty) {
              return const Center(child: Text("No transactions found"));
            }

            return Column(
              children: transactions.map((entry) {
                final color = entry.paymentStatus == 'Paid'
                    ? Colors.green
                    : entry.paymentStatus == 'Partial'
                    ? Colors.orange
                    : Colors.red;

                return Card(
                  child: ListTile(
                    leading: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.circle, color: color, size: 10),
                        const SizedBox(height: 4),
                        const Icon(Icons.receipt_long),
                      ],
                    ),
                    title: Text("${entry.cropName} - ${entry.bags}"),
                    subtitle: Text("Rate: ${entry.rate} | ${entry.dateTime}"),
                    trailing: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(entry.amount ?? "₹ 0",
                            style: const TextStyle(fontWeight: FontWeight.bold)),
                        Text(entry.paymentStatus ?? "",
                            style: TextStyle(color: color)),
                      ],
                    ),
                  ),
                );
              }).toList(),
            );
          }),
        ]),
      ),
    );
  }

  Widget _summary(String label, String value, {Color color = Colors.black}) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12)
      ),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            Text(label, style: const TextStyle(fontSize: 14, color: Colors.grey)),
            const SizedBox(height: 4),
            Text(value, style: TextStyle(fontWeight: FontWeight.bold, color: color)),
          ],
        ),
      ),
    );
  }

  Widget _filterDropdown(String defaultVal, Function(String) onChange) {
    return Flexible(
      child: DropdownButtonFormField<String>(
        isDense: true,
        padding: EdgeInsets.zero,
        style: TextStyle(fontSize: 12,color: Colors.black),
        borderRadius: BorderRadius.circular(18),
        decoration:  InputDecoration(
          focusedBorder:  OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
          enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
          contentPadding: EdgeInsets.symmetric(horizontal: 8,vertical: 0),


            border: OutlineInputBorder()),
        value: defaultVal,
        items: [defaultVal].map((val) => DropdownMenuItem(value: val, child: Text(val))).toList(),
        onChanged: (val) => onChange(val!),
      ),
    );
  }

  Widget _buildTransactionTile(IconData icon, String label, String subLabel, String time, Color bgColor, Color iconColor) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: Colors.grey.shade200, blurRadius: 5)],
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 20,
            backgroundColor: bgColor,
            child: Icon(icon, color: iconColor),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 2),
                Text(subLabel, style: const TextStyle(color: Colors.grey)),
              ],
            ),
          ),
          Text(time, style: const TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }
}
