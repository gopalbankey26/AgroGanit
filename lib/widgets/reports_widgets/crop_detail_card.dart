import 'package:flutter/material.dart';

class CropDetailCard extends StatelessWidget {
  const CropDetailCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text("Cost Breakdown", style: TextStyle(fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text("• Seeds: ₹5,200"),
            Text("• Fertilizers: ₹7,800"),
            Text("• Labor: ₹9,300"),
            Text("• Equipment: ₹4,200"),
            Text("• Transportation: ₹1,800"),
            SizedBox(height: 12),
            Text("Yield & Market", style: TextStyle(fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text("Expected Yield: 21 quintals/acre"),
            Text("Market Price: ₹2,000/quintal"),
          ],
        ),
      ),
    );
  }
}