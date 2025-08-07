import 'package:agro_ganit/controllers/crop_controller.dart';
import 'package:agro_ganit/utils/app_colors.dart';
import 'package:agro_ganit/utils/common_app_bar.dart';
import 'package:agro_ganit/utils/common_button.dart';
import 'package:agro_ganit/utils/validators.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddCropScreen extends StatelessWidget {
  final CropController controller = Get.put(CropController());


  AddCropScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: const CommonAppBar(
        title: "Add New Crop/Field",
      ),
      floatingActionButton: Obx(
        () {
          return controller.isLoading.value ? const CircularProgressIndicator() : CommonButton(
            onTap: () {
              if(controller.formKey.currentState!.validate())
              {
                controller.saveCrop();

              }
            },
            text: 'Add Crop',
            width: MediaQuery.sizeOf(context).width * 0.9,
          );
        },
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GetBuilder<CropController>(
          builder: (ctrl) => SingleChildScrollView(
            child: Form(
              key: controller.formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildLabel(
                      "Field Name*",
                      const Icon(
                        Icons.agriculture,
                        color: AppColors.primary,
                      )),
                  _buildTextField("Enter field name", controller.fieldNameController,validator: (value)=>Validators.isFiled(value,text: 'Field')),
                  const SizedBox(height: 12),
                  _buildLabel(
                      "Crop Name*",
                      const Icon(
                        Icons.flare_outlined,
                        color: AppColors.primary,
                      )),
                  _buildTextField("Enter crop name", controller.cropNameController,validator: (value)=>Validators.isFiled(value,text: 'Crop name')),
                  const SizedBox(height: 12),
                  _buildLabel(
                      "Field Size*",
                      const Icon(
                        Icons.landscape_outlined,
                        color: AppColors.primary,
                      )),
                  Row(
                    children: [
                      Expanded(
                          child: _buildTextField(
                            keyboardType: TextInputType.number,

                        "Enter size",
                            controller.fieldSizeController,
                      validator: (value)=>Validators.isFiled(value,text: 'Field size')
                      )),
                      const SizedBox(width: 10),
                      Obx(() => Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            decoration: BoxDecoration(

                              border: Border.all(color: Colors.grey.shade300 ),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: DropdownButtonHideUnderline(

                              child: DropdownButton<String>(
                                padding: EdgeInsets.zero,
                                value: controller.selectedUnit.value,
                                items: controller.landType
                                    .map((unit) => DropdownMenuItem<String>(
                                          value: unit,
                                          child: Text(unit),
                                        ))
                                    .toList(),
                                onChanged: (value) {
                                  if (value != null) {
                                    controller.selectedUnit.value = value;
                                  }
                                },
                              ),
                            ),
                          )),
                    ],
                  ),
                  const SizedBox(height: 12),
                  _buildLabel(
                      "Crop Type*",
                      const Icon(
                        Icons.bloodtype_outlined,
                        color: AppColors.primary,
                      )),
                  Container(
                    width: MediaQuery.sizeOf(context).width,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(

                      border: Border.all(color: Colors.grey.shade300 ),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        value: controller.selectedCrop.value,
                        items: controller.cropType
                            .map((unit) => DropdownMenuItem<String>(
                          value: unit,
                          child: Text(unit),
                        ))
                            .toList(),
                        onChanged: (value) {
                          if (value != null) {
                            controller.selectedCrop.value = value;
                          }
                        },
                      ),
                    ),
                  ),
                  // _buildTextField("Select crop type", cropTypeController),
                  const SizedBox(height: 12),
                  _buildLabel(
                      "Sowing Date*",
                      const Icon(
                        Icons.date_range,
                        color: AppColors.primary,
                      )),
                  InkWell(
                    onTap: () async {
                      final selected = await showDatePicker(
                        context: context,
                        initialDate: DateTime.now(),
                        firstDate: DateTime(2000),
                        lastDate: DateTime(2100),
                      );
                      if (selected != null) {
                        ctrl.setSowingDate(selected);
                      }
                    },
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                          vertical: 10, horizontal: 12),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.shade300),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Text(
                        ctrl.sowingDate == null
                            ? "-/-/-"
                            : "${ctrl.sowingDate!.day}/${ctrl.sowingDate!.month}/${ctrl.sowingDate!.year}",
                        style: const TextStyle(fontSize: 16),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  _buildLabel(
                      "Irrigation Source",
                      const Icon(
                        Icons.water_rounded,
                        color: AppColors.primary,
                      )),
                  Row(
                    children: [
                      _irrigationButton(ctrl, "Canal"),
                      const SizedBox(width: 10),
                      _irrigationButton(ctrl, "Tubewell"),
                    ],
                  ),
                  const SizedBox(height: 12),
                  _buildLabel(
                      "Additional Notes",
                      const Icon(
                        Icons.notes,
                        color: AppColors.primary,
                      )),
                  _buildTextField(
                      "Enter any additional information", controller.notesController,
                      maxLines: 3),
                  const SizedBox(
                    height: 100,
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _irrigationButton(CropController ctrl, String label) {
    final isSelected = ctrl.selectedIrrigation == label;
    return Expanded(
      child: GestureDetector(
        onTap: () => ctrl.selectIrrigation(label),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(
            color: isSelected ? Colors.green.shade100 : Colors.white,
            border: Border.all(color: Colors.grey.shade400),
            borderRadius: BorderRadius.circular(8),
          ),
          alignment: Alignment.center,
          child: Text(label),
        ),
      ),
    );
  }

  Widget _buildLabel(String text, Icon icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6.0),
      child: Row(
        children: [
          icon,
          const SizedBox(
            width: 10,
          ),
          Text(
            text,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  Widget _buildTextField(
      String hint,
      TextEditingController controller, {
        int maxLines = 1,
        String? Function(String?)? validator,
        TextInputType keyboardType=TextInputType.text
        // nullable validator
      }) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      validator: validator,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        isDense: true,
        hintText: hint,
        contentPadding:
        const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.grey.shade300),
          borderRadius: const BorderRadius.all(Radius.circular(18)),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.grey.shade300),
          borderRadius: const BorderRadius.all(Radius.circular(18)),
        ),
      ),
    );
  }

}
