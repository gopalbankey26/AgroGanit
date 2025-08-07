import 'package:agro_ganit/utils/app_colors.dart';
import 'package:flutter/material.dart';

class RecentActivities extends StatelessWidget {
  final List<Map<String, dynamic>> recentActivitiesList;

  const RecentActivities({super.key, required this.recentActivitiesList});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: Colors.grey.shade400, blurRadius: 4)],
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Recent Activities",
                  style: TextStyle(fontWeight: FontWeight.bold)),
              TextButton(onPressed: null, child: Text("View All",style: TextStyle(color: AppColors.primary),)),
            ],
          ),
          ...recentActivitiesList.map((task) => ListTile(
                leading: CircleAvatar(
                  backgroundColor: const Color(0xFF2E7D32).withOpacity(0.1),
                  child: Icon(task['icon'], color: const Color(0xFF2E7D32)),
                ),
                title: Text(
                  task['title'],
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      task['time'],
                      style: const TextStyle(color: AppColors.lightGrey),
                    ),
                    Text(task['detail'],
                        style: const TextStyle(color: AppColors.lightGrey)),
                  ],
                ),
                // trailing: const Icon(Icons.more_vert),
              ))
        ],
      ),
    );
  }
}
