// File: models/task_model.dart

enum TaskPriority { low, medium, high }

TaskPriority priorityFromString(String? value) {
  switch (value?.toLowerCase()) {
    case 'high':
      return TaskPriority.high;
    case 'medium':
      return TaskPriority.medium;
    case 'low':
    default:
      return TaskPriority.low;
  }
}

String priorityToString(TaskPriority priority) {
  switch (priority) {
    case TaskPriority.high:
      return "High";
    case TaskPriority.medium:
      return "Medium";
    case TaskPriority.low:
    default:
      return "Low";
  }
}

class TaskModel {
  String id;
  String title;
  String field;
  DateTime startTime;
  DateTime endTime;
  String category;
  TaskPriority priority;
  String notes;
  bool remind;
  Duration remindBefore;
  String assignee;
  bool isRecurring;
  bool considerWeather;
  bool isCompleted;

  TaskModel({
    required this.id,
    required this.title,
    required this.field,
    required this.startTime,
    required this.endTime,
    required this.category,
    this.priority = TaskPriority.low,
    this.notes = '',
    this.remind = false,
    this.remindBefore = const Duration(minutes: 0),
    this.assignee = '',
    this.isRecurring = false,
    this.considerWeather = false,
    this.isCompleted = false,
  });

  factory TaskModel.fromJson(Map<String, dynamic> json) {
    return TaskModel(
      id: json['id'].toString(),
      title: json['task_name'] ?? "",
      field: json['field'] ?? "",
      startTime: DateTime.parse(json['start_datetime']),
      endTime: json['end_datetime'] != null
          ? DateTime.parse(json['end_datetime'])
          : DateTime.parse(json['start_datetime']),
      category: json['category'] ?? "",
      priority: priorityFromString(json['priority']),
      notes: json['details'] ?? "",
      remind: json['reminder'] != null,
      remindBefore: const Duration(minutes: 15), // optionally parse
      assignee: json['assigned_to'] ?? "",
      isRecurring: false, // adjust if coming from backend
      considerWeather: json['weather_sensitive'] ?? false,
      isCompleted: json['is_completed'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "task_name": title,
      "field": field,
      "start_datetime": startTime.toIso8601String(),
      "end_datetime": endTime.toIso8601String(),
      "category": category,
      "priority": priorityToString(priority),
      "details": notes,
      "reminder": remind,
      "assigned_to": assignee,
      "weather_sensitive": considerWeather,
      "is_completed": isCompleted,
      // You can add recurrence/remindBefore fields if needed
    };
  }
}
