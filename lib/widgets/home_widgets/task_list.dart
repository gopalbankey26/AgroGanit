import 'package:agro_ganit/controllers/add_task_controller.dart';
import 'package:agro_ganit/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TaskList extends StatelessWidget {

   TaskList({super.key,});
  final taskController = Get.put(AddTaskController());


  @override
  Widget build(BuildContext context) {
    return Obx(() {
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
                Text("Upcoming Tasks",
                    style: TextStyle(fontWeight: FontWeight.bold)),
                TextButton(onPressed: null, child: Text("View All",style: TextStyle(color: AppColors.primary),)),
              ],
            ),
            ...taskController.upcomingTasks.map((task) => ListTile(
              leading: CircleAvatar(
                backgroundColor: const Color(0xFF2E7D32).withOpacity(0.1),
                child: const Icon(Icons.task_alt_outlined, color: Color(0xFF2E7D32)),
              ),
              title: Text(
                task.title,
                style: const TextStyle(fontWeight: FontWeight.w500),
              ),
              subtitle: Text(
                task.title,
                style: const TextStyle(color: AppColors.lightGrey),
              ),
              trailing: const Icon(
                Icons.more_vert,
                color: AppColors.lightGrey,
              ),
            ))
          ],
        ),
      );
    },);
  }
}
