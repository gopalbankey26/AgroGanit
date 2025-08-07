import 'package:agro_ganit/utils/app_colors.dart';
import 'package:agro_ganit/views/home_views/add_crop_screen.dart';
import 'package:agro_ganit/views/home_views/add_expense_view.dart';
import 'package:agro_ganit/views/home_views/add_sale_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
class DashboardGridItem extends StatelessWidget {
  final IconData icon;
  final String label;
  void Function()? onTap;
   DashboardGridItem({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap
  });

  @override
  Widget build(BuildContext context) {
    final width=MediaQuery.sizeOf(context).width;
    final height=MediaQuery.sizeOf(context).height;
    return GestureDetector(
      onTap:onTap,

      //     () {
      //   if (label == "Add Crop") {
      //
      //     Get.to(()=>AddCropScreen());
      //   } else if (label == "Add Expense") {
      //     Get.to(()=>AddExpensePage());
      //
      //     // showModalBottomSheet(
      //     //   context: context,
      //     //   isScrollControlled: true,
      //     //   builder: (_) => const AddExpenseModal(),
      //     // );
      //   }
      //   else{
      //     Get.to(()=>AddSalePage());
      //
      //   }
      // },
      child: Card(
        elevation: 2,
        child: Container(
          width: width * .22,
          height: width * .3,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            // boxShadow: [BoxShadow(color: Colors.grey.shade400, blurRadius: 4)],
          ),
          padding: const EdgeInsets.all(8),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              CircleAvatar(
                backgroundColor: AppColors.primary,
                radius: 24,
                child: Icon(icon, color: Colors.white),
              ),
              const SizedBox(height: 8),
              Text(
                label,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
              )
            ],
          ),
        ),
      ),
    );
  }
}

