import 'package:agro_ganit/models/advisory_contact_model.dart';
import 'package:flutter/material.dart';
import 'package:agro_ganit/utils/app_colors.dart';
import 'package:url_launcher/url_launcher.dart';

class ContactCard extends StatelessWidget {
  final AdvisoryContactsModel contact;
  final bool isDepartment;

  const ContactCard({
    super.key,
    required this.contact,
    this.isDepartment = false,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: isDepartment ? Colors.blue.shade50 : Colors.green.shade50,
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ListTile(
        title: Text(contact.name ?? '',
            style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(
            "${contact.designation ?? ''}\n\n${contact.district ?? ''}\n${contact.specialization ?? ''}"),
        trailing: ElevatedButton.icon(
          icon: const Icon(Icons.call, color: AppColors.white),
          onPressed: () {
            final phone = contact.phone ?? '';
            if (phone.isNotEmpty) {
              final uri = Uri.parse("tel:$phone");
              launchUrl(uri); // Requires url_launcher
            }
          },
          label: const Text(
            "Call",
            style: TextStyle(color: AppColors.white),
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: isDepartment ? Colors.blue : Colors.green,
          ),
        ),
      ),
    );
  }
}
