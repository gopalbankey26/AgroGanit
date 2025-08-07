import 'package:agro_ganit/utils/common_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/labour_controller.dart';

class MarkAttendancePopup extends StatelessWidget {
  final controller = Get.find<LabourController>();

  MarkAttendancePopup({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Container(

        constraints:  BoxConstraints(maxHeight: Get.height * 0.8,),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Mark Daily Attendance", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () => Get.back(),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.calendar_today, size: 16),
                const SizedBox(width: 8),
                Obx(() => Text(
                  controller.selectedDate.value.toString().split(" ")[0],
                  style: const TextStyle(fontWeight: FontWeight.bold),
                )),
                const Spacer(),
                TextButton(
                  onPressed: () async {
                    DateTime? picked = await showDatePicker(
                      context: context,
                      initialDate: controller.selectedDate.value,
                      firstDate: DateTime(2020),
                      lastDate: DateTime(2100),
                    );
                    if (picked != null) controller.changeDate(picked);
                  },
                  child: const Text("Change Date", style: TextStyle(color: Colors.blue)),
                ),
              ],
            ),
            const SizedBox(height: 10),
            // Row(
            //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //   children: [
            //     ElevatedButton(
            //       onPressed: () {},
            //       style: ElevatedButton.styleFrom(backgroundColor: Colors.green.shade100),
            //       child: const Text("Mark All Present", style: TextStyle(color: Colors.green)),
            //     ),
            //     ElevatedButton(
            //       onPressed: () {},
            //       style: ElevatedButton.styleFrom(backgroundColor: Colors.grey.shade200),
            //       child: const Text("Mark All Absent", style: TextStyle(color: Colors.black)),
            //     ),
            //   ],
            // ),
            // const SizedBox(height: 10),
            Expanded(
              child: Obx(
                    () => ListView.builder(
                  itemCount: controller.attendanceList.length,
                  itemBuilder: (_, index) {
                    final labour = controller.attendanceList[index];
                    return Column(
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(labour.name, style: const TextStyle(fontWeight: FontWeight.w600)),
                                  Text("₹${labour.dailyWage} per day", style: const TextStyle(color: Colors.grey)),
                                ],
                              ),
                            ),
                            _attendanceChip("P", labour.attendanceStatus == 'P', Colors.green, () {
                              controller.markAttendanceById(labour.id.toString(), 'present');
                              controller.markAttendance(labour.name, 'P');

                            }),
                            const SizedBox(width: 8),
                            _attendanceChip("A", labour.attendanceStatus == 'A', Colors.red, () {
                              controller.markAttendance(labour.name, 'A');
                              controller.markAttendanceById(labour.id.toString(), 'present');
                            }),
                            const SizedBox(width: 8),
                            _attendanceChip("H", labour.attendanceStatus == 'H', Colors.orange, (){
                              controller.markAttendance(labour.name, 'H');
                              controller.markAttendanceById(labour.id.toString(), 'half_day');
                            }),
                          ],
                        ),
                        const Divider(),
                      ],
                    );
                  },
                ),
              ),
            ),
            const SizedBox(height: 12),
            // CommonButton(onTap:() => Get.back() ,text: "Save Attendance",),
          ],
        ),
      ),
    );
  }

  Widget _attendanceChip(String label, bool selected, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: CircleAvatar(
        radius: 14,
        backgroundColor: selected ? color : Colors.grey.shade200,
        child: Text(label, style: TextStyle(color: selected ? Colors.white : Colors.black)),
      ),
    );
  }
}
