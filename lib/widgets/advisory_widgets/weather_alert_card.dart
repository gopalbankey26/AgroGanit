import 'package:flutter/material.dart';

class WeatherAlertCard extends StatelessWidget {
  const WeatherAlertCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.yellow.shade100,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: const [
          Icon(Icons.warning, color: Colors.orange),
          SizedBox(width: 10),
          Expanded(
            child: Text(
              "High temperatures expected for the next 3 days. Consider additional irrigation for your wheat crop.",
              style: TextStyle(fontSize: 14),
            ),
          )
        ],
      ),
    );
  }
}