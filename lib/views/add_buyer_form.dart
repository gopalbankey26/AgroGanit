
import 'package:agro_ganit/controllers/buyer_ledger_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddBuyerForm extends StatelessWidget {


  @override
  Widget build(BuildContext context) {
    final controller=Get.find<BuyerLedgerController>();
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text("Add New Buyer", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            _input("Buyer Name", controller.nameCtrl),
            _input("Mobile Number", controller.mobileCtrl),
            _input("Market Location", controller.marketCtrl),
            _input("Notes (Optional)", controller.notesCtrl),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
                Obx(() => ElevatedButton(
                  onPressed: controller.isLoading.value ? null : controller.addBuyer,
                  child: controller.isLoading.value
                      ? const SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                  )
                      : const Text("Save Buyer"),
                ))

              ],
            )
          ],
        ),
      ),
    );
  }

  Widget _input(String label, TextEditingController ctrl) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: TextField(
        controller: ctrl,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        ),
      ),
    );
  }
}
