import 'package:agro_ganit/controllers/profile_controller.dart';
import 'package:agro_ganit/widgets/profile_widgets/export_section.dart';
import 'package:agro_ganit/widgets/profile_widgets/membership_card.dart';
import 'package:agro_ganit/widgets/profile_widgets/notifications_section.dart';
import 'package:agro_ganit/widgets/profile_widgets/personal_info_section.dart';
import 'package:agro_ganit/widgets/profile_widgets/preferences_section.dart';
import 'package:agro_ganit/widgets/profile_widgets/profile_header_card.dart';
import 'package:agro_ganit/widgets/profile_widgets/security_section.dart';
import 'package:agro_ganit/widgets/profile_widgets/support_section.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class ProfileView extends StatelessWidget {
  final ProfileController controller = Get.put(ProfileController());

   ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Profile'),
        automaticallyImplyLeading: false,
        // centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        // actions: const [Icon(Icons.close)],
        leading: Image.asset(
          'assets/images/home_logo.png',
          width: 70,
        ),
      ),
      body: const SingleChildScrollView(
        padding: EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ProfileHeaderCard(),
            SizedBox(height: 16),
            PersonalInfoSection(),
            SizedBox(height: 16),
            PreferencesSection(),
            SizedBox(height: 16),
            MembershipCard(),
            SizedBox(height: 16),
            NotificationsSection(),
            // SizedBox(height: 16),
            // BackupSection(),
            SizedBox(height: 16),
            ExportSection(),
            SizedBox(height: 16),
            SecuritySection(),
            SizedBox(height: 16),
            SupportSection(),
            SizedBox(height: 16),
            Center(child: Text("Version 2.4.1 (Build 203)", style: TextStyle(color: Colors.grey))),
            Center(child: Text("© 2025 logo. All rights reserved.", style: TextStyle(color: Colors.grey))),
            SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}