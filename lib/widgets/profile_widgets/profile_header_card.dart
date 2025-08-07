import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:agro_ganit/controllers/profile_controller.dart';

class ProfileHeaderCard extends StatelessWidget {
  const ProfileHeaderCard({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ProfileController>();
    return Obx(() => Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Column(
        children: [
          Container(
            width: MediaQuery.sizeOf(context).width,
            decoration: const BoxDecoration(
              borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
              gradient: LinearGradient(colors: [Colors.blueAccent, Colors.lightBlueAccent]),
            ),
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                const Icon(Icons.verified_user, size: 48, color: Colors.white),
                const SizedBox(height: 10),
                Text(controller.userName.value, style: const TextStyle(fontSize: 18, color: Colors.white, fontWeight: FontWeight.bold)),
                const Text("Premium Member", style: TextStyle(color: Colors.white70)),
                Text(controller.location.value, style: const TextStyle(color: Colors.white70)),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                // _infoBox("Orders", controller.orders.toString()),
                _infoBox("Points", controller.points.toString()),
                // _infoBox("Rating", controller.rating.toString()),
              ],
            ),
          ),
        ],
      ),
    ));
  }

  Widget _infoBox(String label, String value) {
    return Column(
      children: [
        Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        Text(label, style: const TextStyle(color: Colors.grey)),
      ],
    );
  }
}