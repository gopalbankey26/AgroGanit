import 'package:agro_ganit/controllers/shop_ledger_controller.dart';
import 'package:agro_ganit/models/shop_model.dart';
import 'package:agro_ganit/utils/app_colors.dart';
import 'package:agro_ganit/utils/common_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'add_shop_form.dart';

class ShopPurchaseLedgerPage extends StatelessWidget {
  final controller = Get.put(ShopLedgerController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CommonAppBar(
        title: "Shop Purchase Ledger",
      ),


      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            Row(
              children: [
                Obx(() => Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey.shade300),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<ShopModel>(
                        hint: const Text("Select a shop"),
                        isExpanded: true,
                        value: controller.selectedShop.value,
                        items: controller.shopList.map((shop) {
                          return DropdownMenuItem<ShopModel>(
                            value: shop,
                            child: Text(shop.name ?? ''),
                          );
                        }).toList(),
                        onChanged: (shop) {
                          controller.selectedShop.value = shop;
                        },
                      ),
                    ),
                  ),
                )),
                TextButton(
                  onPressed: () {
                    Get.dialog(AddShopForm());
                  },
                  child: const Text("+ Add New Shop",
                      style: TextStyle(color: Colors.green)),
                ),
              ],
            ),
            const SizedBox(height: 16),
             Row(
               mainAxisAlignment: MainAxisAlignment.spaceBetween,
               mainAxisSize: MainAxisSize.max,
              children: [
                InkWell(
                  onTap: () async {
                    final selected = await showDatePicker(
                      context: context,
                      initialDate: DateTime.now(),
                      firstDate: DateTime(2000),
                      lastDate: DateTime(2100),
                    );
                    if (selected != null) {
                      controller.setSowingDate(selected);
                    }
                  },
                  child: Container(
                    width: Get.width * 0.35,
                    padding: const EdgeInsets.symmetric(
                        vertical: 10, horizontal: 12),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey.shade300),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Text(
                      controller.sowingDate == null
                          ? "From Date"
                          : "${controller.sowingDate!.day}/${controller.sowingDate!.month}/${controller.sowingDate!.year}",
                      style: const TextStyle(fontSize: 16),
                    ),
                  ),
                ),

                // Expanded(
                //     child: TextField(
                //         decoration: InputDecoration(
                //             prefixIcon: Icon(Icons.calendar_today),
                //             hintText: "From Date"))),
                InkWell(
                  onTap: () async {
                    final selected = await showDatePicker(
                      context: context,
                      initialDate: DateTime.now(),
                      firstDate: DateTime(2000),
                      lastDate: DateTime(2100),
                    );
                    if (selected != null) {
                      controller.setSowingDate(selected);
                    }
                  },
                  child: Container(
                    width: Get.width * 0.35,

                    padding: const EdgeInsets.symmetric(
                        vertical: 10, horizontal: 12),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey.shade300),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Text(
                      controller.sowingDate == null
                          ? "To Date"
                          : "${controller.sowingDate!.day}/${controller.sowingDate!.month}/${controller.sowingDate!.year}",
                      style: const TextStyle(fontSize: 16),
                    ),
                  ),
                ),

                Icon(Icons.download)
              ],
            ),
            const SizedBox(height: 20),
            Obx(() => Card(
              color: Colors.white,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  elevation: 2,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Ledger Summary',style: TextStyle(fontWeight: FontWeight.w500,fontSize: 16),),
                        const SizedBox(
                          height: 10,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _summaryItem("Total Amount",
                                    "₹ ${controller.totalAmount}"),
                                const SizedBox(
                                  height: 10,
                                ),
                                _summaryItem(
                                    "Total Due", "₹ ${controller.totalDue}",
                                    color: Colors.red),
                              ],
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _summaryItem(
                                    "Total Paid", "₹ ${controller.totalPaid}",
                                    color: Colors.green),
                                const SizedBox(
                                  height: 10,
                                ),
                                _summaryItem("Last Transaction",
                                    controller.lastTransactionDate.value),
                              ],
                            ),
                            const SizedBox()
                          ],
                        ),
                      ],
                    ),
                  ),
                )),
            const SizedBox(height: 16),
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Transaction History",
                    style: TextStyle(fontWeight: FontWeight.bold)),
                Text("Filter", style: TextStyle(color: Colors.green)),
              ],
            ),
            const SizedBox(height: 8),
            Expanded(
              child: Obx(() =>  controller.isLoading.value ? const Center(child: CircularProgressIndicator())  : ListView.builder(
                itemCount: controller.bills.length,
                itemBuilder: (_, index) {
                  final bill = controller.bills[index];
                  return Card(
                    color: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    elevation: 2,
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text("Bill #${bill.billNo ?? ''}",
                                  style: const TextStyle(fontWeight: FontWeight.w600)),
                              Text("₹ ${bill.totalAmount ?? 0}",
                                  style: const TextStyle(fontWeight: FontWeight.bold)),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text("${bill.date ?? ''}",
                              style: const TextStyle(color: Colors.grey)),
                          const SizedBox(height: 8),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(5),
                                  color: bill.status == 'Paid'
                                      ? Colors.green.withOpacity(.5)
                                      : bill.status == 'Partial Paid'
                                      ? Colors.orange.withOpacity(.5)
                                      : Colors.red.withOpacity(.5),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Text(bill.status ?? '',
                                      style: const TextStyle(color: Colors.white)),
                                ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Image.asset('assets/images/script.png', height: 40),
                              const SizedBox(width: 10),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text("Paid Amount",
                                      style: TextStyle(color: AppColors.lightGrey)),
                                  Text("₹ ${bill.paidAmount ?? 0}",
                                      style: const TextStyle(color: Colors.green)),
                                ],
                              ),
                              const SizedBox(width: 20),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text("Due Amount",
                                      style: TextStyle(color: AppColors.lightGrey)),
                                  Text("₹ ${bill.dueAmount ?? 0}",
                                      style: const TextStyle(color: Colors.red)),
                                ],
                              ),
                            ],
                          )
                        ],
                      ),
                    ),
                  );
                },
              )
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _summaryItem(String label, String value,
      {Color color = Colors.black}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 14, color: Colors.grey,fontWeight: FontWeight.w500)),
        const SizedBox(height: 4),
        Text(value,
            style: TextStyle(fontWeight: FontWeight.bold, color: color)),
      ],
    );
  }
}
