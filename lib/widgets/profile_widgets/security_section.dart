import 'package:agro_ganit/routes/app_routes.dart';
import 'package:agro_ganit/utils/snack_bar.dart';
import 'package:agro_ganit/utils/storage.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SecuritySection extends StatelessWidget {
  const SecuritySection({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        children: [
          Container(
            decoration: BoxDecoration(
                color: Colors.red.shade100,
                borderRadius: BorderRadius.only(topLeft: Radius.circular(10),topRight:Radius.circular(10) )
            ),
            height: 45,
            width: Get.width,
            child: Center(child: Text("Security",style: TextStyle(fontWeight: FontWeight.bold),)),
          ),
          const ListTile(leading: Icon(Icons.lock,color: Colors.red,), title: Text("Change Password"), trailing: Icon(Icons.arrow_forward_ios, size: 16)),
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.red),
            title: const Text("Logout This Device"),
            trailing: ElevatedButton(
              onPressed: () {
                // call logout function
                StorageUtil.clear();
                Get.offAllNamed(AppRoutes.login);
                SnackbarUtil.success("Logged Out", "You have been logged out successfully.");
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              child: const Text(
                "Logout",
                style: TextStyle(color: Colors.white),
              ),
            ),
          ),

          ListTile(
            leading: const Icon(Icons.power_settings_new,color: Colors.red,),
            title: const Text("Logout All Devices"),
            trailing: ElevatedButton(onPressed: () {}, child: const Text("Logout All",style: TextStyle(color: Colors.white),), style: ElevatedButton.styleFrom(backgroundColor: Colors.red)),
          ),
        ],
      ),
    );
  }
}