import 'package:agro_ganit/models/labour_model.dart';
import 'package:agro_ganit/models/task_model.dart';
import 'package:agro_ganit/services/api_service.dart';
import 'package:agro_ganit/utils/api_urls.dart';
import 'package:agro_ganit/utils/snack_bar.dart';
import 'package:agro_ganit/utils/storage.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class AddTaskController extends GetxController {

  RxList<LabourModel> labours = <LabourModel>[].obs;

  var tasks = <TaskModel>[].obs;
  RxList<TaskModel> todayTasks = <TaskModel>[].obs;
  RxList<TaskModel> upcomingTasks = <TaskModel>[].obs;
  RxList<TaskModel> completedTasks = <TaskModel>[].obs;


  var isLoading=false.obs;
  final taskNameController = TextEditingController();
  final taskDetailController = TextEditingController();

  final fields = ["North Field", "East Field", "Potato Field"];
  var selectedField = "North Field".obs;

  final priorities = ["Low", "Medium", "High"];
  var selectedPriority = "Low".obs;

  final reminderTimes = [
    "At time of task",
    "15 minutes before",
    "1 hour before",
    "1 day before"
  ];
  var reminderEnabled = true.obs;
  var selectedReminder = "At time of task".obs;


  final assignees  = <LabourModel>[].obs;
  // final assignees = ["Myself (Rajesh Kumar)", "John Smith", "Entire Team"];
  var selectedAssignee = Rxn<LabourModel>();

  final categories = [
    "Irrigation",
    "Fertilization",
    "Harvesting",
    "Planting",
    "Maintenance",
    "Other"
  ];
  var selectedCategory = RxnString();

  var startDate = Rxn<DateTime>();
  var startTime = Rxn<TimeOfDay>();
  var endDate = Rxn<DateTime>();
  var endTime = Rxn<TimeOfDay>();

  var isRecurring = false.obs;
  var considerWeather = true.obs;

  @override
  void onInit() {
    // TODO: implement onInit

    fetchTasks();
    fetchLabours();

    super.onInit();
  }


  Future<void> fetchLabours() async {
    try {
      isLoading.value = true;

      final response = await ApiService.get(
        ApiUrls.labourList, // Make sure this is defined in your ApiUrls
        token: StorageUtil.accessToken,
      );


      print(response);
      if (response is List) {
        labours.value = response.map((e) => LabourModel.fromJson(e)).toList();
        assignees.addAll(labours.value);
        print('lenght${labours.length}');
      } else {
        SnackbarUtil.error("Error", "Unexpected response from server.");
      }

      isLoading.value = false;
    } catch (e) {
      isLoading.value = false;
      SnackbarUtil.error("Error", e.toString().replaceAll("Exception: ", ""));
    }
  }



  Future<void> fetchTasks() async {
    try {
      isLoading.value = true;

      final response = await ApiService.get(ApiUrls.tasks, token: StorageUtil.accessToken);

      if (response is List) {
        final all = response.map((e) => TaskModel.fromJson(e)).toList();

        // 🔥 Don't assign from itself
        tasks.value = all;

        final now = DateTime.now();
        final today = DateTime(now.year, now.month, now.day);

        todayTasks.value = all
            .where((task) =>
        !task.isCompleted &&
            task.startTime.year == today.year &&
            task.startTime.month == today.month &&
            task.startTime.day == today.day)
            .toList();

        upcomingTasks.value = all
            .where((task) =>
        !task.isCompleted &&
            task.startTime.isAfter(today))
            .toList();

        completedTasks.value = all
            .where((task) => task.isCompleted)
            .toList();
      }

      isLoading.value = false;
    } catch (e) {
      isLoading.value = false;
      Get.snackbar("Error", e.toString());
    }
  }



      // pickers
  void selectStartDate() async {
    DateTime? picked = await showDatePicker(
      context: Get.context!,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      startDate.value = picked;
    }
  }

  void selectStartTime() async {
    TimeOfDay? picked = await showTimePicker(
      context: Get.context!,
      initialTime: TimeOfDay.now(),
    );
    if (picked != null) {
      startTime.value = picked;
    }
  }

  void selectEndDate() async {
    DateTime? picked = await showDatePicker(
      context: Get.context!,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      endDate.value = picked;
    }
  }

  void selectEndTime() async {
    TimeOfDay? picked = await showTimePicker(
      context: Get.context!,
      initialTime: TimeOfDay.now(),
    );
    if (picked != null) {
      endTime.value = picked;
    }
  }

  void selectPriority(String value) => selectedPriority.value = value;

  Color getPriorityColor(String value) {
    switch (value) {
      case "High":
        return Colors.red;
      case "Medium":
        return Colors.orange;
      default:
        return Colors.green;
    }
  }

  void toggleReminder(bool value) => reminderEnabled.value = value;

  void selectReminder(String? value) => selectedReminder.value = value ?? '';

  void selectAssignee(LabourModel? value) => selectedAssignee.value = value  ;

  void toggleRecurring(bool value) => isRecurring.value = value;

  void toggleWeather(bool value) => considerWeather.value = value;

  void selectField(String? value) => selectedField.value = value ?? '';

  void selectCategory(String? value) => selectedCategory.value = value;


  Future<void> saveTask() async {
    if (taskNameController.text.trim().isEmpty) {
      SnackbarUtil.error("Error", "Please enter task name");
      return;
    }

    if (startDate.value == null || startTime.value == null) {
      SnackbarUtil.error("Error", "Please select start date & time");
      return;
    }

    if (selectedCategory.value == null) {
      SnackbarUtil.error("Error", "Please select category");
      return;
    }

    // combine start date + time into ISO string
    final startDateTime = DateTime(
      startDate.value!.year,
      startDate.value!.month,
      startDate.value!.day,
      startTime.value!.hour,
      startTime.value!.minute,
    ).toUtc();

    // same for end date/time if provided
    DateTime? endDateTime;
    if (endDate.value != null && endTime.value != null) {
      endDateTime = DateTime(
        endDate.value!.year,
        endDate.value!.month,
        endDate.value!.day,
        endTime.value!.hour,
        endTime.value!.minute,
      ).toUtc();
    }

    final token = StorageUtil.accessToken;

    final data = {
      "task_name": taskNameController.text.trim(),
      "category": selectedCategory.value ?? "",
      "crop": "Wheat",  // you can link this dynamically later
      "field": selectedField.value,
      "start_datetime": startDateTime.toIso8601String(),
      "end_datetime": endDateTime?.toIso8601String(),
      "reminder": selectedReminder.value,
      "assigned_to": selectedAssignee.value?.name ?? '',
      "priority": selectedPriority.value,
      "weather_sensitive": considerWeather.value,
      "details": taskDetailController.text.trim(),
    };

    try {
      isLoading.value = true;
      final response = await ApiService.post(
          ApiUrls.addTask,
          data,
          token: token
      );
      isLoading.value = false;

      final message = response['success'] == true
          ? "Task saved successfully"
          : "Failed to save task";

      SnackbarUtil.success("Success", message);

      clearForm();
      fetchTasks(); // ✅ refresh main task list


    } catch (e) {
      isLoading.value = false;
      SnackbarUtil.error("Error", e.toString().replaceAll("Exception: ", ""));
    }
  }

  void clearForm() {
    taskNameController.clear();
    taskDetailController.clear();
    selectedCategory.value = null;
    startDate.value = null;
    startTime.value = null;
    endDate.value = null;
    endTime.value = null;
    selectedPriority.value = "Low";
    selectedReminder.value = "At time of task";
    selectedAssignee.value = assignees.value.first;
    isRecurring.value = false;
    considerWeather.value = true;
  }

  Future<void> markTaskComplete(String taskId) async {
    try {
      final response = await ApiService.post(
        "Task/tasks/$taskId/complete/",
        {}, // No body required
        token: StorageUtil.accessToken,
      );

      print(response);

      if (response is Map && response['success'] == true) {
        SnackbarUtil.success("Success", response['message'] ?? "Task marked complete");
        fetchTasks(); // Refresh the task list
      } else {
        SnackbarUtil.error("Error", response['message'] ?? "Failed to complete task");
      }
    } catch (e) {
      SnackbarUtil.error("Error", e.toString().replaceAll("Exception: ", ""));
    }
  }



}
