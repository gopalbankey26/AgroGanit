import 'dart:ui';

import 'package:agro_ganit/controllers/profile_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BackupSection extends StatelessWidget {
  const BackupSection({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<ProfileController>();
    return Card(
      child: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              color: Colors.teal.shade50,
              borderRadius: BorderRadius.only(topLeft: Radius.circular(10),topRight:Radius.circular(10) )
            ),
            height: 45,
            width: Get.width,
            child: Center(child: Text("Data & Backup",style: TextStyle(fontWeight: FontWeight.bold),)),
          ),
          ListTile(
            leading: const Icon(Icons.cloud_upload,color: Colors.teal,),
            title: const Text("Backup Now"),
            trailing: ElevatedButton(
                style: ButtonStyle(backgroundColor: WidgetStatePropertyAll(Colors.teal)),
                onPressed: () {}, child: const Text("Backup",style: TextStyle(color: Colors.white),)),
          ),
          ListTile(
            leading: const Icon(Icons.restore,color:Colors.teal),
            title: const Text("Restore Backup"),
            trailing: OutlinedButton(onPressed: () {}, child: const Text("Restore")),
          ),
          SwitchListTile(
            value: c.syncOnWifi.value,
            onChanged: (v) => c.syncOnWifi.value = v,
            title: const Text("Sync on Wi-Fi Only"),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Text("Last backup: ${c.lastBackup.value}", style: const TextStyle(color: Colors.grey)),
          )
        ],
      ),
    );
  }
}