import 'package:agro_ganit/controllers/bottom_nav_bar_controller.dart';
import 'package:agro_ganit/views/advisory_views/advisory_view.dart';
import 'package:agro_ganit/views/home_views/home_screen.dart';
import 'package:agro_ganit/views/profile_view.dart';
import 'package:agro_ganit/views/reports_views/reports_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:agro_ganit/views/task_views/task_page.dart';

class BottomNavView extends StatelessWidget {
  BottomNavView({super.key});
  final BottomNavController controller = Get.put(BottomNavController());

  final List<Widget> pages = [
    HomeScreen(),
     TaskPage(),
    ReportsView(),
    AdvisoryView(),
     ProfileView(),
  ];

  @override
  Widget build(BuildContext context) {
    return Obx(() => Scaffold(
      body: pages[controller.selectedIndex.value],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: controller.selectedIndex.value,
        onTap: controller.changeTab,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF2E7D32),
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.calendar_today), label: 'Tasks'),
          BottomNavigationBarItem(icon: Icon(Icons.bar_chart), label: 'Reports'),
          BottomNavigationBarItem(icon: Icon(Icons.agriculture), label: 'Advisory'),
          BottomNavigationBarItem(icon: Icon(Icons.menu), label: 'Menu'),
        ],
      ),
    ));
  }
}
