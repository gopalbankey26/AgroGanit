import 'package:agro_ganit/controllers/add_task_controller.dart';
import 'package:agro_ganit/models/task_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'add_task.dart';

class TaskPage extends StatelessWidget {
  TaskPage({super.key});
  var controller;
  @override
  Widget build(BuildContext context) {
    controller = Get.find<AddTaskController>(); // ✅ Access controller

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: Image.asset('assets/images/home_logo.png', width: 70),
        title: const Text("Tasks", style: TextStyle(color: Colors.black)),
        centerTitle: false,
        actions: const [
          Icon(Icons.search, color: Colors.black),
          SizedBox(width: 12),
          Icon(Icons.filter_list, color: Colors.black),
          SizedBox(width: 12),
        ],
      ),
      body: Obx(() => controller.isLoading.value
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _calendarHeader(),
                  const SizedBox(height: 20),
                  _taskSection(
                      "Today's Tasks", _taskList(controller.todayTasks)),
                  _taskSection(
                      "Upcoming Tasks", _taskList(controller.upcomingTasks)),
                  _taskSection("Completed Tasks",
                      _taskList(controller.completedTasks, completed: true)),
                ],
              ),
            )),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Get.to(() => AddTask()),
        backgroundColor: Colors.green,
        child: const Icon(Icons.add),
      ),
    );
  }

  List<Widget> _taskList(List<TaskModel> tasks, {bool completed = false}) {
    return tasks.map((task) {
      final status = completed ? "Completed" : priorityToString(task.priority);
      final emoji = "🌾"; // Optional: add logic if you want emoji per category

      final time = completed
          ? "${task.endTime.day}/${task.endTime.month}/${task.endTime.year}"
          : "${_formatTime(task.startTime)} - ${_formatTime(task.endTime)}";

      return _taskCard(
          task.title, task.field, time, status, emoji, task.id.toString(),
          completed: completed);
    }).toList();
  }

  String _formatTime(DateTime time) {
    final hour = time.hour > 12 ? time.hour - 12 : time.hour;
    final period = time.hour >= 12 ? "PM" : "AM";
    return "$hour:${time.minute.toString().padLeft(2, '0')} $period";
  }

  Widget _calendarHeader() {
    return Column(
      children: [
        Container(
          height: 40,
          decoration: BoxDecoration(
            color: Colors.grey.shade200,
            borderRadius: BorderRadius.circular(25),
          ),
          child: Row(
            children: [
              _tabButton("List View", true),
              _tabButton("Calendar", false),
            ],
          ),
        ),
        const SizedBox(height: 12),
        const Text("June 2025", style: TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        SizedBox(
          height: 80,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: 30,
            itemBuilder: (ctx, i) {
              final day = i + 1;
              return Container(
                width: 60,
                margin: const EdgeInsets.symmetric(horizontal: 4),
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: day == 30 ? Colors.green.shade100 : Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    Text("Sun", style: TextStyle(fontSize: 10)),
                    Text("$day", style: TextStyle(fontWeight: FontWeight.bold)),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _tabButton(String text, bool selected) {
    return Expanded(
      child: Container(
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(25),
        ),
        child: Text(text, style: TextStyle(fontWeight: FontWeight.bold)),
      ),
    );
  }

  Widget _taskSection(String title, List<Widget> tasks) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionHeader(title),
        const SizedBox(height: 8),
        ...tasks,
        const SizedBox(height: 24),
      ],
    );
  }

  Widget _sectionHeader(String title) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        const Text("View All", style: TextStyle(color: Colors.green)),
      ],
    );
  }

  Widget _taskCard(String title, String location, String time, String status,
      String emoji, String id,
      {bool completed = false}) {
    final color = {
      "Low": Colors.green.shade100,
      "Medium": Colors.yellow.shade100,
      "High": Colors.red.shade100,
      "Completed": Colors.grey.shade300
    }[status]!;
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
          color: Colors.white, borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(emoji, style: const TextStyle(fontSize: 20)),
              const SizedBox(width: 8),
              Expanded(
                  child: Text(title,
                      style: TextStyle(fontWeight: FontWeight.bold))),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                    color: color, borderRadius: BorderRadius.circular(12)),
                child: Text(status, style: const TextStyle(fontSize: 12)),
              )
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(Icons.access_time, size: 16),
              const SizedBox(width: 6),
              Text(time),
              const SizedBox(width: 16),
              const Icon(Icons.location_on_outlined, size: 16),
              const SizedBox(width: 4),
              Text(location),
            ],
          ),
          if (!completed) const SizedBox(height: 6),
          if (!completed)
            GestureDetector(
                onTap: () {
                  Get.defaultDialog(
                    title: "Confirm",
                    middleText: "Are you sure you want to complete this task?",
                    textCancel: "No",
                    textConfirm: "Yes",
                    confirmTextColor: Colors.white,
                    onConfirm: () {
                      Get.back(); // Close dialog
                      controller.markTaskComplete(id);
                    },
                  );
                },
                child: Text("✓ Mark Complete",
                    style: TextStyle(color: Colors.green.shade700))),
        ],
      ),
    );
  }
}
