import 'dart:io';
import 'package:agro_ganit/controllers/add_expense_controller.dart';
import 'package:agro_ganit/utils/app_colors.dart';
import 'package:agro_ganit/utils/common_app_bar.dart';
import 'package:agro_ganit/utils/common_button.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class AddExpensePage extends StatelessWidget {
  final controller = Get.put(AddExpenseController());
  final _formKey = GlobalKey<FormState>();

  final cropOptions = ['गेहूं', 'चना', 'सोयाबीन'];
  final categories = ["labour", "fertilizer", "seeds", "equipment"];
  final categoryLabels = {
    "labour": "मजदूर (Labour)",
    "fertilizer": "खाद (Fertilizer)",
    "seeds": "बीज (Seeds)",
    "equipment": "उपकरण (Equipment)"
  };
  final paymentTypes = ['नियमित (Regular)', 'अग्रिम (Advance)'];
  final paymentMethods = ['नकद (Cash)', 'UPI', 'बैंक (Bank)'];

  AddExpensePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CommonAppBar(
        title: 'खर्च जोड़ें (Add Expense)',
      ),
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.green.shade50,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    children: [
                      fieldTitle('फसल चुनें (Select Crop)*',
                          icon: Icons.agriculture),
                      Obx(() => DropdownButtonFormField<String>(
                            value: controller.selectedCrop.value.isEmpty
                                ? null
                                : controller.selectedCrop.value,
                            hint: const Text('फसल चुनें...'),
                            decoration: InputDecoration(
                              isDense: true,
                              border: InputBorder.none,
                              enabledBorder: OutlineInputBorder(
                                  borderSide:
                                      BorderSide(color: Colors.grey.shade300),
                                  borderRadius: const BorderRadius.all(
                                      Radius.circular(18))),
                              focusedBorder: OutlineInputBorder(
                                  borderSide:
                                      BorderSide(color: Colors.grey.shade300),
                                  borderRadius: const BorderRadius.all(
                                    Radius.circular(18),
                                  )),
                            ),
                            items: cropOptions
                                .map((e) =>
                                    DropdownMenuItem(value: e, child: Text(e)))
                                .toList(),
                            onChanged: (val) =>
                                controller.selectedCrop.value = val ?? '',
                          )),
                    ],
                  )),
              fieldTitle('खर्च की श्रेणी (Expense Category)*',
                  icon: Icons.folder_open),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: categories.map((cat) => categoryCard(cat)).toList(),
              ),
              const SizedBox(height: 20),
              Obx(() => controller.selectedCategory.value.isNotEmpty
                  ? Column(children: categoryFields())
                  : const SizedBox()),
              const SizedBox(height: 16),
              fieldTitle('भुगतान प्रकार (Payment Type)', icon: Icons.payment),
              Obx(() => Row(
                    children: paymentTypes
                        .map((type) => paymentTypeOption(type))
                        .toList(),
                  )),
              const SizedBox(height: 16),
              fieldTitle('राशि (Amount)*', icon: Icons.attach_money),
              TextFormField(
                controller: controller.amountController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  hintText: '0.00',
                  isDense: true,
                  border: InputBorder.none,
                  enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey.shade300),
                      borderRadius: const BorderRadius.all(Radius.circular(18))),
                  focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey.shade300),
                      borderRadius: const BorderRadius.all(
                        Radius.circular(18),
                      )),
                ),
                validator: (value) => value!.isEmpty ? 'राशि दर्ज करें' : null,
              ),
              const SizedBox(height: 16),
              fieldTitle('तारीख (Date)*', icon: Icons.date_range),
              Obx(() {
                controller.dateController.text = controller.expenseDate.value != null
                    ? DateFormat('dd-MM-yyyy').format(controller.expenseDate.value!)
                    : '';
                return TextFormField(
                  readOnly: true,
                  controller: controller.dateController,
                  onTap: () => controller.pickExpenseDate(context),
                  decoration: InputDecoration(
                    hintText: 'तारीख चुनें',
                    isDense: true,
                    border: InputBorder.none,
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey.shade300),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey.shade300),
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),
                );
              }),

              const SizedBox(height: 16),
              fieldTitle('भुगतान का तरीका (Payment Method)*',
                  icon: Icons.account_balance_wallet),
              Obx(() => Row(
                    children: paymentMethods
                        .map((method) => paymentMethodOption(method))
                        .toList(),
                  )),
              const SizedBox(height: 16),
              fieldTitle('नोट्स (Notes)', icon: Icons.note_alt),
              TextFormField(
                controller: controller.notesController,
                decoration: InputDecoration(
                  hintText:'अतिरिक्त जानकारी यहाँ लिखें...',
                  isDense: true,
                  border: InputBorder.none,
                  enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey.shade300),
                      borderRadius:
                          const BorderRadius.all(Radius.circular(18))),
                  focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey.shade300),
                      borderRadius: const BorderRadius.all(
                        Radius.circular(18),
                      )),
                ),
              ),
              const SizedBox(height: 16),
              fieldTitle('बिल की फोटो (Bill Photo)', icon: Icons.image),
              Obx(() => controller.billPhoto.value == null
                  ? DottedBorder(
                borderType: BorderType.RRect, // 🔥 this makes radius apply correctly

                color: AppColors.lightGrey,
                    radius:const Radius.circular(20),
                    padding: EdgeInsets.all(20),

                    child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(16),
                        decoration: const BoxDecoration(
                          // border: Border.all(color: Colors.grey.shade300),
                          // borderRadius: BorderRadius.circular(12),
                        ),
                        child: Center(
                          child: InkWell(
                            onTap: controller.pickBillPhoto,
                            child: const Text('यहाँ क्लिक करके अपलोड करें'),
                          ),
                        ),
                      ),
                  )
                  : Stack(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.file(
                            File(controller.billPhoto.value!.path),
                            height: 140,
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        ),
                        Positioned(
                          top: 4,
                          right: 4,
                          child: CircleAvatar(
                            radius: 14,
                            backgroundColor: Colors.black54,
                            child: IconButton(
                              icon: const Icon(Icons.close,
                                  size: 14, color: Colors.white),
                              onPressed: controller.clearPhoto,
                            ),
                          ),
                        )
                      ],
                    )),
              const SizedBox(height: 24),
         Obx(() {
           return
          controller.isLoading.value ? Center(child: CircularProgressIndicator()) :  CommonButton(text: 'खर्च सेव करें', onTap: () {
             if (_formKey.currentState!.validate()) {
               controller. saveExpense();
               // Save logic here
             }
           },);
         },),
            const  SizedBox(height: 10,),
              // SizedBox(
              //   width: double.infinity,
              //   child: ElevatedButton.icon(
              //     icon: const Icon(Icons.save),
              //     onPressed: () {
              //       if (_formKey.currentState!.validate()) {
              //         // Save logic here
              //       }
              //     },
              //     label: const Text('खर्च सेव करें'),
              //     style: ElevatedButton.styleFrom(
              //         padding: const EdgeInsets.all(14)),
              //   ),
              // )
            ],
          ),
        ),
      ),
    );
  }

  Widget fieldTitle(String title, {required IconData icon}) => Padding(
        padding: const EdgeInsets.only(bottom: 6, top: 16),
        child: Row(
          children: [
            Icon(icon, size: 18, color: Colors.green),
            const SizedBox(width: 8),
            Text(title,
                style:
                    const TextStyle(fontWeight: FontWeight.bold, fontSize: 14))
          ],
        ),
      );

  Widget categoryCard(String category) {
    return Obx(() {
      final isSelected = controller.selectedCategory.value == category;
      final icon = category == 'labour'
          ? Icons.groups
          : category == 'fertilizer'
              ? Icons.science
              : category == 'seeds'
                  ? Icons.grass
                  : Icons.build;

      return GestureDetector(
        onTap: () => controller.selectedCategory.value = category,
        child: Container(
          width: Get.width / 2 - 24,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            border: Border.all(
                color: isSelected ? Colors.green : Colors.grey.shade300),
            borderRadius: BorderRadius.circular(12),
            color: isSelected ? Colors.green.shade50 : Colors.white,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon,
                  size: 28, color: isSelected ? Colors.green : Colors.grey),
              const SizedBox(height: 6),
              Text(
                categoryLabels[category]!,
                style: const TextStyle(fontSize: 12),
                textAlign: TextAlign.center,
              )
            ],
          ),
        ),
      );
    });
  }

  List<Widget> categoryFields() {
    final cat = controller.selectedCategory.value;

    if (cat == 'labour') {
      return [
        fieldTitle('मजदूर का नाम', icon: Icons.groups),
        TextFormField(
          controller: controller.labourNameController,
          decoration: InputDecoration(
            hintText: 'मजदूर का नाम दर्ज करें',
            isDense: true,
            border: InputBorder.none,
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(18),
            ),
          ),
        ),
        fieldTitle('कार्य विवरण', icon: Icons.description),
        TextFormField(
          controller: controller.workDescriptionController,
          decoration: InputDecoration(
            hintText: 'कार्य विवरण',
            isDense: true,
            border: InputBorder.none,
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(18),
            ),
          ),
        ),
        fieldTitle('दिहाड़ी मजदूरी', icon: Icons.currency_rupee),
        TextFormField(
          controller: controller.dailyWageController,
          keyboardType: TextInputType.number,
          decoration: InputDecoration(
            hintText: '₹0.00',
            isDense: true,
            border: InputBorder.none,
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(18),
            ),
          ),
        ),
      ];
    } else if (cat == 'fertilizer') {
      return [
        fieldTitle('दुकान का नाम', icon: Icons.store),
        TextFormField(
          controller: controller.shopNameController,
          decoration: InputDecoration(
            hintText: 'दुकान का नाम दर्ज करें',
            isDense: true,
            border: InputBorder.none,
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(18),
            ),
          ),
        ),
      ];
    } else if (cat == 'seeds') {
      return [
        fieldTitle('बीज का नाम', icon: Icons.grass),
        TextFormField(
          controller: controller.seedNameController,
          decoration: InputDecoration(
            hintText: 'बीज का नाम दर्ज करें',
            isDense: true,
            border: InputBorder.none,
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(18),
            ),
          ),
        ),
      ];
    } else if (cat == 'equipment') {
      return [
        fieldTitle('उपकरण का नाम', icon: Icons.build),
        TextFormField(
          controller: controller.equipmentNameController,
          decoration: InputDecoration(
            hintText: 'उपकरण का नाम दर्ज करें',
            isDense: true,
            border: InputBorder.none,
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(18),
            ),
          ),
        ),
        fieldTitle('उपकरण प्रकार', icon: Icons.category),
        TextFormField(
          controller: controller.equipmentTypeController,
          decoration: InputDecoration(
            hintText: 'उपकरण का प्रकार दर्ज करें',
            isDense: true,
            border: InputBorder.none,
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(18),
            ),
          ),
        ),
        fieldTitle('विक्रेता का नाम', icon: Icons.store),
        TextFormField(
          controller: controller.vendorNameController,
          decoration: InputDecoration(
            hintText: 'विक्रेता का नाम दर्ज करें',
            isDense: true,
            border: InputBorder.none,
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(18),
            ),
          ),
        ),
      ];
    } else {
      return [];
    }
  }

  Widget paymentTypeOption(String type) {
    final isSelected = controller.paymentType.value == type;
    return Expanded(
      child: InkWell(
        onTap: () => controller.paymentType.value = type,
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 4),
          padding: const EdgeInsets.symmetric(vertical: 12),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            border: Border.all(color: isSelected ? Colors.green : Colors.grey),
            borderRadius: BorderRadius.circular(8),
            color: isSelected ? Colors.green.shade50 : Colors.white,
          ),
          child: Text(type, style: const TextStyle(fontSize: 14)),
        ),
      ),
    );
  }

  Widget paymentMethodOption(String method) {
    final isSelected = controller.paymentMethod.value == method;
    final icon = method.contains('Cash')
        ? Icons.money
        : method.contains('UPI')
            ? Icons.qr_code
            : Icons.account_balance;

    return Expanded(
      child: InkWell(
        onTap: () => controller.paymentMethod.value = method,
        child: Container(
          margin: const EdgeInsets.all(4),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            border: Border.all(color: isSelected ? Colors.green : Colors.grey),
            borderRadius: BorderRadius.circular(14),
            color: isSelected ? Colors.green.shade50 : Colors.white,
          ),
          child: Column(
            children: [
              Icon(icon, color: isSelected ? Colors.green : Colors.black),
              const SizedBox(height: 4),
              Text(method,
                  style: const TextStyle(fontSize: 12),
                  textAlign: TextAlign.center)
            ],
          ),
        ),
      ),
    );
  }
}
