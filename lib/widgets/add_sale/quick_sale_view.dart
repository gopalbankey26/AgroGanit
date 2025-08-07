import 'package:agro_ganit/controllers/sale_controller.dart';
import 'package:agro_ganit/utils/app_colors.dart';
import 'package:agro_ganit/utils/common_button.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
class QuickSaleView extends StatelessWidget {
  final controller = Get.find<SaleController>();

  QuickSaleView({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        fieldTitle(icon: Icons.upload_file,'Upload Receipt'),

        DottedBorder(
          borderType: BorderType.RRect,
          color: AppColors.lightGrey,
          radius: const Radius.circular(20,),
          dashPattern: [6, 4],
          child: InkWell(
            onTap: controller.pickReceipt,
            child: Container(
              height: 100,
              width: double.infinity,
              alignment: Alignment.center,
              child: controller.receipt == null
                  ? const Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.camera_alt_outlined, size: 36, color: Colors.grey),
                  SizedBox(height: 8),
                  Text("Tap to upload receipt photo"),
                ],
              )
                  : Image.file(controller.receipt!, height: 100),
            ),
          ),
        ),
        const SizedBox(height: 16),
        fieldTitle(icon: Icons.currency_rupee,'Total Amount'),

        TextField(
          controller: controller.amountController,
          keyboardType: TextInputType.number,
          decoration: InputDecoration(
            hintText: "0.00",
            prefixIcon: const Icon(Icons.currency_rupee),
            isDense: true,
            border: InputBorder.none,
            enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.grey.shade300),
                borderRadius:
                const BorderRadius.all(Radius.circular(18))),
            focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.grey.shade300),
                borderRadius: const BorderRadius.all(
                  Radius.circular(18),
                )),
          ),

        ),
       const  SizedBox(height: 10,),
        TextField(
            decoration: InputDecoration(
              hintText: "Any additional payment details...",
              isDense: true,
              border: InputBorder.none,
              enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey.shade300),
                  borderRadius:
                  const BorderRadius.all(Radius.circular(18))),
              focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey.shade300),
                  borderRadius: const BorderRadius.all(
                    Radius.circular(18),
                  )),
            ),

            // decoration: _inputDecoration("Any additional payment details..."),
            onChanged: (v) => controller.paymentNotes = v),
        const SizedBox(height: 24),
       Obx(() {
         return controller.isLoading.value ? const Center(child:  CircularProgressIndicator()) :  CommonButton(text: 'Save Sale', onTap: () {
           controller. addQuickSale();

         },);
       },)
        // _SaveButton(),
      ],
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
  InputDecoration _inputDecoration(String label) {
    return InputDecoration(
      fillColor: Colors.white,
      filled: true,

      hintText: label,
      hintStyle: const TextStyle(
          fontSize: 14,
          color: AppColors.lightGrey,
          fontWeight: FontWeight.normal),
      // labelText: label,
      border: InputBorder.none,
      isDense: true,
      enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.grey.shade300),
          borderRadius: const BorderRadius.all(Radius.circular(18))),
      focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.grey.shade300),
          borderRadius: const BorderRadius.all(
            Radius.circular(18),
          )),
    );
  }

}
