import 'package:agro_ganit/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SupportSection extends StatelessWidget {
  const SupportSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        children: [
          Container(
            decoration: BoxDecoration(
                color: Colors.green.shade50,
                borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(10),
                    topRight: Radius.circular(10))),
            height: 45,
            width: Get.width,
            child: Center(
                child: Text(
              "Help & Support",
              style: TextStyle(fontWeight: FontWeight.bold),
            )),
          ),
          const ListTile(
              leading: Icon(
                Icons.call,
                color: AppColors.primary,
              ),
              title: Text("Call Support"),
              trailing: Text("+91 98765 43210")),
          const ListTile(
              leading: Icon(
                Icons.ondemand_video,
                color: AppColors.primary,
              ),
              title: Text("Watch Tutorial"),
              trailing: Icon(Icons.arrow_forward_ios, size: 16)),
          ListTile(
            leading: const Icon(
              Icons.share,
              color: AppColors.primary,
            ),
            title: const Text("Share This App"),
            trailing: OutlinedButton(
                onPressed: () {},
                child: const Text(
                  "Share",
                  style: TextStyle(
                    color: AppColors.primary,
                  ),
                ),
            ),
          ),
        ],
      ),
    );
  }
}
