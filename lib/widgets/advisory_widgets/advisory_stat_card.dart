import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AdvisoryStatCard extends StatelessWidget {
  final String count;
  final String label;
  final Color color;

  const AdvisoryStatCard({super.key, required this.count, required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: Get.width * 0.29,
      height: Get.height * 0.15,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: color),
      ),
      child: Column(
        children: [
          Text(count, style: TextStyle(fontSize: 22, color: color, fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Text(label, textAlign: TextAlign.center, style: TextStyle(fontSize: 13)),
        ],
      ),
    );
  }
}