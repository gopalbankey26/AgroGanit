import 'package:agro_ganit/views/crop_buyer_ledger_page.dart';
import 'package:agro_ganit/views/labour_views/labour_record_ledger_view.dart';
import 'package:agro_ganit/views/shop_purchase_ledger_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MenuPanel extends StatelessWidget {
  const MenuPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(

        title: const Text('Menu'),
        automaticallyImplyLeading: false,
      ),
      body: Padding(
        padding: const EdgeInsets.only(left: 20,right: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [


            const Text("Records & Ledgers", style: TextStyle(color: Colors.grey, fontSize: 13)),
            const SizedBox(height: 8),

            InkWell(
                onTap: () {
                  Get.to(()=>LabourRecordLedgerView());

                },
                child: _menuTile(Icons.groups_outlined, "Labour Record Ledger")),
            const SizedBox(height: 8),

            InkWell(
                onTap: () {
                  Get.to(()=>CropBuyerLedgerPage());

                },
                child: _menuTile(Icons.recycling_outlined, "Crop Buyer Ledger")),
            const SizedBox(height: 8),

            InkWell(
                onTap: () {
                  Get.to(()=>ShopPurchaseLedgerPage());

                },
                child: _menuTile(Icons.storefront_outlined, "Purchase Party Ledger")),

            const Divider(height: 32),

            const Text("Settings", style: TextStyle(color: Colors.grey, fontSize: 13)),
            const SizedBox(height: 8),

            _menuTile(Icons.headset_mic_outlined, "Help & Support", showAdd: false),
            const SizedBox(height: 8),

            _menuTile(Icons.settings_outlined, "Settings", showAdd: false),
            const SizedBox(height: 8),

            _menuTile(Icons.person_outline, "Profile", showAdd: false),
          ],
        ),
      ),
    );
  }

  static Widget _menuTile(IconData icon, String title, {bool showAdd = true}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(icon, color: Colors.green),
              const SizedBox(width: 10),
              Text(title, style: const TextStyle(fontSize: 15)),
            ],
          ),
          if (showAdd)
            const Icon(Icons.add, color: Colors.green),
        ],
      ),
    );
  }
}
