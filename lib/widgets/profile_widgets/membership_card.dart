import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:agro_ganit/controllers/profile_controller.dart';

class MembershipCard extends StatelessWidget {
  const MembershipCard({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<ProfileController>();
    return Card(
      color: Colors.orange.shade100,
      child: ListTile(
        leading: const Icon(Icons.workspace_premium, color: Colors.orange),
        title: Text(c.membershipPlan.value),
        subtitle: Text("Valid until ${c.membershipValidTill.value}"),
        trailing: ElevatedButton(
          onPressed: () {},
          child: const Text("Upgrade Plan"),
          style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
        ),
      ),
    );
  }
}