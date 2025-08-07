import 'package:flutter/material.dart';

class CropROICard extends StatelessWidget {
  const CropROICard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.green.shade50,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: const Icon(Icons.agriculture, color: Colors.orange),
        title: const Text("Wheat - 5 acres"),
        subtitle: const Text("Investment ₹28,500\nRevenue ₹42,000\nROI 47%"),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Text("Profit ₹13,500", style: TextStyle(color: Colors.green)),
            Text("Profitable", style: TextStyle(color: Colors.green)),
          ],
        ),
      ),
    );
  }
}