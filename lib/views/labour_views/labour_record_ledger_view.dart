import 'package:agro_ganit/controllers/labour_controller.dart';
import 'package:agro_ganit/utils/app_colors.dart';
import 'package:agro_ganit/views/labour_views/mark_attendence.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'add_labour_form.dart';

class LabourRecordLedgerView extends StatelessWidget {
   LabourRecordLedgerView({super.key});

     var controller= Get.put(LabourController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        foregroundColor: Colors.white,
        elevation: 0.5,
        backgroundColor: AppColors.primary,
        title: const Text(
          "Labour Record Ledger",
          style: TextStyle(fontSize: 16),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, ),
          onPressed: () => Get.back(),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Chip(
              label: const Text("EN | हिंदी"),
              backgroundColor: Colors.grey.shade200,
            ),
          )
        ],
      ),
      body: Column(
        children: [
          // Buttons
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                // Add Labour Button
                Expanded(
                  child: InkWell(
                    onTap: () =>                       Get.dialog(AddLabourPopup()),
                    borderRadius: BorderRadius.circular(10),
                    child: Container(
                      height: 48,
                      decoration: BoxDecoration(
                        color: Colors.deepPurple,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.person_add, color: Colors.white),
                          SizedBox(width: 8),
                          Text(
                            "Add Labour",
                            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),

                // Mark Attendance Button
                Expanded(
                  child: InkWell(
                    onTap: () {
                      controller.attendanceList.value=controller.labours;
                      // controller.setStaticAttendanceList(); // 💡 important!
                      Get.dialog(MarkAttendancePopup());
                    },
                    borderRadius: BorderRadius.circular(10),
                    child: Container(
                      height: 48,
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.calendar_today, color: Colors.white),
                          SizedBox(width: 8),
                          Text(
                            "Mark Daily \nAttendance",
                            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Search Bar
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: TextField(
              controller: controller.searchCtrl,
              onChanged: (val) {
                controller.searchQuery.value = val;
              },
              decoration: InputDecoration(
                isDense: true,
                hintText: 'Search by labour name',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
          ),


          // Filter Tabs
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildChip("All", ),
                _buildChip("Present", ),
                _buildChip("Absent", ),

              ],
            ),
          ),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.0,),
          child: Row(

              children: [
                 Icon(Icons.date_range, size: 18),
                 SizedBox(width: 4),
                 Text("Date Range"),
              ],
            ),
        ),
        const  SizedBox(height: 10,),

          // Table Header
          Container(
            color: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: const Row(
              children: [
                Expanded(child: Text("Date", style: TextStyle(fontWeight: FontWeight.bold))),
                Expanded(child: Text("Name", style: TextStyle(fontWeight: FontWeight.bold))),
                Expanded(child: Text("Attendance", style: TextStyle(fontWeight: FontWeight.bold))),
              ],
            ),
          ),

          // Attendance List
          // Expanded(
          //   child: ListView.builder(
          //     itemCount: 9,
          //     padding: const EdgeInsets.all(0),
          //     itemBuilder: (_, index) {
          //       final date = index < 3 ? "06 Jun 2025" : index < 6 ? "05 Jun 2025" : "04 Jun 2025";
          //       final names = ["Rajesh Kumar", "Sunita Devi", "Mohan Singh"];
          //       final name = names[index % 3];
          //       return Container(
          //         color: Colors.white,
          //         padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          //         child: Row(
          //           children: [
          //             Expanded(child: Text(date)),
          //             Expanded(child: Text(name)),
          //           ],
          //         ),
          //       );
          //     },
          //   ),
          // ),

          Expanded(
            child: Obx(() {
              return controller.isLoading.value
                  ? const Center(child: CircularProgressIndicator())
                  : ListView.builder(
                itemCount: controller.filteredLabourList.length,
                padding: const EdgeInsets.all(0),
                itemBuilder: (_, index) {
                  final item = controller.filteredLabourList[index];
                  return Container(
                    color: Colors.white,
                    padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    child: Row(
                      children: [
                        Expanded(child: Text(item.date ?? '')),
                        Expanded(child: Text(item.labour?.name ?? '')),
                        Expanded(child: Text(item.status?.capitalize ?? '')),
                      ],
                    ),
                  );
                },
              );
            }),
          )


        ],
      ),

      // Download Button
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: AppColors.primary,
        child: const Icon(Icons.download,color: Colors.white,),
      ),
    );
  }

  Widget _buildChip(String label,) {
    return Obx(() {
      return ChoiceChip(
        label: Text(label),
        selected: controller.selectedType.value ==label,
        selectedColor: Colors.deepPurple.shade50,
        backgroundColor: Colors.grey.shade200,
        labelStyle: TextStyle(color: (controller.selectedType.value ==label) ? Colors.deepPurple : Colors.black),
        onSelected: (_) {
          controller.selectedType.value=label;

        },
      );
    },);
  }
}
