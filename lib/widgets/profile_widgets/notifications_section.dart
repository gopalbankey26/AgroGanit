import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:agro_ganit/controllers/profile_controller.dart';

class NotificationsSection extends StatelessWidget {
  const NotificationsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<ProfileController>();
    return Card(
      child: Column(
        children: [
          Container(
            decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.only(topLeft: Radius.circular(10),topRight:Radius.circular(10) )
            ),
            height: 45,
            width: Get.width,
            child: Center(child: Text("Notifications",style: TextStyle(fontWeight: FontWeight.bold),)),
          ),
          SwitchListTile(
            value: c.taskReminder.value,
            onChanged: (v) => c.taskReminder.value = v,
            title: const Text("Task Reminder"),
          ),
          SwitchListTile(
            value: c.advisoryAlerts.value,
            onChanged: (v) => c.advisoryAlerts.value = v,
            title: const Text("Advisory Alerts"),
          ),
          SwitchListTile(
            value: c.autoSync.value,
            onChanged: (v) => c.autoSync.value = v,
            title: const Text("Auto Sync Notifications"),
          ),
        ],
      ),
    );
  }
}