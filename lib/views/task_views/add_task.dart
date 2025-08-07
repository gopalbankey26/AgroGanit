import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/add_task_controller.dart';

class AddTask extends StatelessWidget {
   AddTask({super.key});
  final controller = Get.put(AddTaskController());

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Get.back(),
        ),
        title: const Text("New Task", style: TextStyle(color: Colors.black)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Obx(() => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _input("Task Name", controller.taskNameController, hint: "Enter task name"),
            _dateTimeSection(controller),
            _categorySelector(controller),
            _prioritySelector(controller),
            _fieldSelector(controller),
            _input("Task Details", controller.taskDetailController, maxLines: 3),
            _reminderOptions(controller),
            _assignTo(controller),
            _toggleOption("Recurring Task", controller.isRecurring.value, controller.toggleRecurring),
            _toggleOption("Consider Weather", controller.considerWeather.value, controller.toggleWeather,
                description: "You'll be notified if weather conditions are not suitable for this task"),
            const SizedBox(height: 24),
            controller.isLoading.value ? Center(child: const  CircularProgressIndicator()) :_submitButton(),
            const SizedBox(height: 24),
          ],
        )),
      ),
    );
  }

  Widget _input(String label, TextEditingController controller, {String? hint, int maxLines = 1}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("$label *", style: const TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 6),
        TextField(
          controller: controller,
          maxLines: maxLines,
          decoration: InputDecoration(
            hintText: hint ?? "",
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            filled: true,
            fillColor: Colors.white,
          ),
        ),
        const SizedBox(height: 16),
      ],
    );
  }

  Widget _dateTimeSection(AddTaskController c) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Start Date & Time *", style: TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 6),
        Row(
          children: [
            Expanded(child: Obx(() => _dateBox(() => c.selectStartDate(),
                text: c.startDate.value != null
                    ? "${c.startDate.value!.day}/${c.startDate.value!.month}/${c.startDate.value!.year}"
                    : "-/-/-"))),
            const SizedBox(width: 12),
            Expanded(child: Obx(() => _timeBox(() => c.selectStartTime(),
                text: c.startTime.value != null
                    ? c.startTime.value!.format(Get.context!)
                    : "--:--"))),
          ],
        ),
        const SizedBox(height: 12),
        const Text("End Date & Time *", style: TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 6),
        Row(
          children: [
            Expanded(child: Obx(() => _dateBox(() => c.selectEndDate(),
                text: c.endDate.value != null
                    ? "${c.endDate.value!.day}/${c.endDate.value!.month}/${c.endDate.value!.year}"
                    : "-/-/-"))),
            const SizedBox(width: 12),
            Expanded(child: Obx(() => _timeBox(() => c.selectEndTime(),
                text: c.endTime.value != null
                    ? c.endTime.value!.format(Get.context!)
                    : "--:--"))),
          ],
        ),
        const SizedBox(height: 8),
        Obx(() {
          if (c.startDate.value != null && c.endDate.value != null && c.startTime.value != null && c.endTime.value != null) {
            final start = DateTime(c.startDate.value!.year, c.startDate.value!.month, c.startDate.value!.day,
                c.startTime.value!.hour, c.startTime.value!.minute);
            final end = DateTime(c.endDate.value!.year, c.endDate.value!.month, c.endDate.value!.day,
                c.endTime.value!.hour, c.endTime.value!.minute);
            final diff = end.difference(start).inHours;
            return Text("✅ Duration: $diff hours");
          } else {
            return const SizedBox();
          }
        }),
        const SizedBox(height: 16),
      ],
    );
  }

  Widget _dateBox(VoidCallback onTap, {required String text}) => GestureDetector(
    onTap: onTap,
    child: Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey),
        borderRadius: BorderRadius.circular(12),
        color: Colors.white,
      ),
      child: Row(
        children: [const Icon(Icons.calendar_today, size: 16), const SizedBox(width: 8), Text(text)],
      ),
    ),
  );

  Widget _timeBox(VoidCallback onTap, {required String text}) => GestureDetector(
    onTap: onTap,
    child: Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey),
        borderRadius: BorderRadius.circular(12),
        color: Colors.white,
      ),
      child: Row(
        children: [const Icon(Icons.access_time, size: 16), const SizedBox(width: 8), Text(text)],
      ),
    ),
  );

  Widget _categorySelector(AddTaskController c) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const Text("Task Category *", style: TextStyle(fontWeight: FontWeight.bold)),
      const SizedBox(height: 8),
      Obx(() => Wrap(
        spacing: 8,
        runSpacing: 8,
        children: c.categories.map((e) => ChoiceChip(
          label: Text(e),
          selected: c.selectedCategory.value == e,
          onSelected: (_) => c.selectCategory(e),
        )).toList(),
      )),
      const SizedBox(height: 16),
    ],
  );

  Widget _prioritySelector(AddTaskController c) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const Text("Priority Level *", style: TextStyle(fontWeight: FontWeight.bold)),
      const SizedBox(height: 8),
      Obx(() => Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: c.priorities.map((label) => GestureDetector(
          onTap: () => c.selectPriority(label),
          child: Column(
            children: [
              CircleAvatar(
                radius: 12,
                backgroundColor: c.getPriorityColor(label),
                child: c.selectedPriority.value == label
                    ? const Icon(Icons.check, size: 12, color: Colors.white)
                    : null,
              ),
              const SizedBox(height: 4),
              Text(label),
            ],
          ),
        )).toList(),
      )),
      const SizedBox(height: 16),
    ],
  );

  Widget _fieldSelector(AddTaskController c) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const Text("Field/Location *", style: TextStyle(fontWeight: FontWeight.bold)),
      const SizedBox(height: 6),
      Obx(() => DropdownButtonFormField(
        value: c.selectedField.value,
        items: c.fields.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
        onChanged: c.selectField,
        decoration: InputDecoration(
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          filled: true,
          fillColor: Colors.white,
        ),
      )),
      const SizedBox(height: 16),
    ],
  );

  Widget _reminderOptions(AddTaskController c) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text("Set Reminder", style: TextStyle(fontWeight: FontWeight.bold)),
          Obx(() => Switch(value: c.reminderEnabled.value, onChanged: c.toggleReminder)),
        ],
      ),
      const SizedBox(height: 8),
      Obx(() => Column(
        children: c.reminderTimes.map((e) => RadioListTile(
          title: Text(e),
          value: e,
          groupValue: c.selectedReminder.value,
          onChanged: c.selectReminder,
        )).toList(),
      )),
      const SizedBox(height: 16),
    ],
  );

  Widget _assignTo(AddTaskController c) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const Text("Assign To", style: TextStyle(fontWeight: FontWeight.bold)),
      const SizedBox(height: 8),
      Obx(() => Column(
        children: c.assignees.map((label) => ListTile(
          title: Text(label.name),
          leading: const Icon(Icons.person_outline),
          trailing: Radio(
            value: label,
            groupValue: c.selectedAssignee.value,
            onChanged: c.selectAssignee,
          ),
        )).toList(),
      )),
      const SizedBox(height: 16),
    ],
  );

  Widget _toggleOption(String label, bool value, Function(bool) onChanged, {String? description}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
            Switch(value: value, onChanged: onChanged),
          ],
        ),
        if (description != null)
          Container(
            padding: const EdgeInsets.all(10),
            margin: const EdgeInsets.only(bottom: 16),
            decoration: BoxDecoration(
              color: Colors.blue.shade50,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                const Icon(Icons.info_outline, color: Colors.blue),
                const SizedBox(width: 8),
                Expanded(child: Text(description)),
              ],
            ),
          )
        else
          const SizedBox(height: 16),
      ],
    );
  }

  Widget _submitButton() => SizedBox(
    width: double.infinity,
    child: ElevatedButton(
      onPressed: () {
        controller.saveTask();
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.green,
        padding: const EdgeInsets.symmetric(vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      child: const Text("Save Task",style: TextStyle(color: Colors.white),),
    ),
  );
}
