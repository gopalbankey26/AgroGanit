import 'package:agro_ganit/controllers/sale_controller.dart';
import 'package:agro_ganit/utils/app_colors.dart';
import 'package:agro_ganit/utils/common_app_bar.dart';
import 'package:agro_ganit/widgets/add_sale/quick_sale_view.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'detailed_sale.dart';

class AddSalePage extends StatelessWidget {
  final controller = Get.put(SaleController());
  final TextEditingController totalAmountController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: const CommonAppBar(
        title: "Add Sale",
      ),
      body: GetBuilder<SaleController>(
        builder: (controller) => SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              fieldTitle(
                  icon: Icons.add_card_sharp, 'Sale Type'),

              // SALE TYPE TOGGLE
              Row(
                children: ['Quick Sale', 'Detailed Sale'].map((type) {
                  final isSelected = controller.saleType == type;
                  return Expanded(
                    child: GestureDetector(
                      onTap: () => controller.setSaleType(type),
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        padding: const EdgeInsets.symmetric(vertical: 25),
                        decoration: BoxDecoration(
                          color:
                              isSelected ?AppColors.background : Colors.white,
                          border: Border.all(
                              color: isSelected
                                  ? AppColors.primary
                                  : AppColors.lightGrey),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        alignment: Alignment.center,
                        child: Column(
                          children: [
                           type == 'Quick Sale'
                                ? Icon(
                                    Icons.quickreply_outlined,
                                    color: isSelected
                                        ? AppColors.primary
                                        : AppColors.lightGrey,
                                  )
                                : Icon(Icons.file_copy_sharp,color: isSelected
                               ? AppColors.primary
                               : AppColors.lightGrey,),
                            Text(
                              type,
                              style: TextStyle(
                                color: isSelected
                                    ? AppColors.primary
                                    : AppColors.lightGrey,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),

              const SizedBox(height: 16),

              // CONDITIONALLY DISPLAY QUICK OR DETAILED VIEW
              controller.saleType == 'Quick Sale'
                  ? QuickSaleView()
                  : DetailedSalePage(),
            ],
          ),
        ),
      ),
    );
  }

  Widget fieldTitle(String title, {required IconData icon}) => Padding(
        padding: const EdgeInsets.only(bottom: 6, top: 16),
        child: Row(
          children: [
            Icon(icon, size: 18, color: Colors.green),
            const SizedBox(width: 8),
            Text(title,
                style:
                    const TextStyle(fontWeight: FontWeight.bold, fontSize: 14))
          ],
        ),
      );
}
