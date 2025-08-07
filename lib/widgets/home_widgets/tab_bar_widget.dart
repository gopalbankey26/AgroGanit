import 'package:agro_ganit/views/task_views/task_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:agro_ganit/views/bottom_bar_views/menu_screen.dart';
class TabBarWidget extends StatelessWidget {
  const TabBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      elevation: 8,
      child: SizedBox(
        height: 60,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildTabItem(Icons.home, "Home", true),
            InkWell(
                onTap: () {
                  Get.to(()=>TaskPage());
                },
                child: _buildTabItem(Icons.calendar_today, "Tasks", false)),
            _buildTabItem(Icons.bar_chart, "Reports", false),
            _buildTabItem(Icons.agriculture, "Advisory", false),
            InkWell(
                onTap: () {
                  Get.to(()=>MenuPanel());
                },
                child: _buildTabItem(Icons.menu, "Menu", false)),
          ],
        ),
      ),
    );
  }

  Widget _buildTabItem(IconData icon, String label, bool isActive) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, color: isActive ? const Color(0xFF2E7D32) : Colors.grey),
        Text(
          label,
          style: TextStyle(
              fontSize: 10,
              color: isActive ? const Color(0xFF2E7D32) : Colors.grey),
        ),
      ],
    );
  }
}
