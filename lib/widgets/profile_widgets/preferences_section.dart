import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:agro_ganit/controllers/profile_controller.dart';

class PreferencesSection extends StatelessWidget {
  const PreferencesSection({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<ProfileController>();
    return Card(
      child: Column(
        children: [
          const ListTile(title: Text("Preferences", style: TextStyle(fontWeight: FontWeight.bold))),
          ListTile(leading: const Icon(Icons.notifications, color: Colors.blue), title: const Text("Push Notifications"), trailing: Obx(() => Switch(value: c.taskReminder.value, onChanged: (v) => c.taskReminder.value = v))),
          ListTile(leading: const Icon(Icons.language, color: Colors.blue), title: const Text("Language"), trailing: Text(c.language.value)),
          ListTile(leading: const Icon(Icons.access_time, color: Colors.blue), title: const Text("Time Zone"), trailing: Text(c.timeZone.value)),
        ],
      ),
    );
  }
}