import 'package:agro_ganit/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class FertilizerShopCard extends StatelessWidget {
  final String name;
  final String address;
  final String timing;
  final String products;
  final String contact;

  const FertilizerShopCard({
    super.key,
    required this.name,
    required this.address,
    required this.timing,
    required this.products,
    required this.contact,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.green.shade50,
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ListTile(
        title: Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text("$address\n\nHours: $timing\nProducts: $products"),
        trailing: ElevatedButton.icon(
          icon: const Icon(Icons.call,color: AppColors.white),
          onPressed: () {
            final phone = contact ?? '';
            if (phone.isNotEmpty) {
              final uri = Uri.parse("tel:$phone");
              launchUrl(uri); // Requires url_launcher
            }
          },
          label: const Text("Call",style: TextStyle(color: AppColors.white),),
          style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
        ),
      ),
    );
  }
}