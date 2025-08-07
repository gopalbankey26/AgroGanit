import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:agro_ganit/controllers/profile_controller.dart';

class PersonalInfoSection extends StatelessWidget {
  const PersonalInfoSection({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ProfileController>();
    return Card(
      child: Column(
        children: [
          const ListTile(title: Text("Personal Information", style: TextStyle(fontWeight: FontWeight.bold))),
          _infoRow(Icons.email, "Email", controller.email.value),
          _infoRow(Icons.phone, "Phone", controller.phone.value),
          _infoRow(Icons.calendar_today, "Date of Birth", controller.dob.value),
        ],
      ),
    );
  }

  Widget _infoRow(IconData icon, String label, String value) {
    return ListTile(
      leading: Icon(icon, color: Colors.blue),
      title: Text(label),
      subtitle: Text(value),
      trailing: const Icon(Icons.edit_outlined, size: 18 ,color: Colors.blue),
    );
  }
}