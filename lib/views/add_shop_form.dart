
import 'package:agro_ganit/controllers/shop_ledger_controller.dart';
import 'package:agro_ganit/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddShopForm extends StatelessWidget {


  @override
  Widget build(BuildContext context) {
    final controller =Get.find<ShopLedgerController>();
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text("Add New Shop", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              _inputField("Shop Name", controller.nameController),
              _inputField("Owner Name", controller.ownerNameController),
              _inputField("Shop Type", controller.typeController),
              _inputField("Mobile Number", controller.mobileController),
              _inputField("Address", controller.addressController),
              _inputField("Notes (Optional)", controller.notesController),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
                  Obx(() => controller.isLoading.value
                      ? const CircularProgressIndicator()  :  ElevatedButton(onPressed: () {
                    controller.addShop().then((value) {
                      controller.fetchShops();
                    },);
                  }, child: const Text("Save Shop",style: TextStyle(color: AppColors.primary),)),
                  ) ],
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _inputField(String label, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: TextField(
        controller: controller,

        decoration: InputDecoration(
          labelStyle: const TextStyle(
              fontSize: 14,
              color: AppColors.lightGrey,
              fontWeight: FontWeight.normal),
          isDense: true,
          labelText: label,
          enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.grey.shade300),
              borderRadius: const BorderRadius.all(Radius.circular(18))),
          focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.grey.shade300),
              borderRadius: const BorderRadius.all(
                Radius.circular(18),
              )),        ),
      ),
    );
  }
}
