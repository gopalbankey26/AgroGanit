import 'package:agro_ganit/utils/common_button.dart';
import 'package:agro_ganit/utils/validators.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/labour_controller.dart';

class AddLabourPopup extends StatelessWidget {
  final controller = Get.find<LabourController>();


  AddLabourPopup({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Container(
        padding: const EdgeInsets.all(20),
        constraints: const BoxConstraints(maxWidth: 400),
        child: Form(
          key: controller.formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Add New Labour", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Get.back(),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              _inputField("Labour Name", controller.nameController,TextInputType.text,(value) => Validators.isFiled(value,text:'Labour name'),),
              _inputField("Mobile Number", controller.mobileController, TextInputType.phone,(value) => Validators.isMobile(value,),),
              _inputField("Daily Wage (\u20B9)", controller.wageController, TextInputType.number,(value) => Validators.isFiled(value,text:'Daily wage'),),
              const SizedBox(height: 10),
              const Text("Gender", style: TextStyle(fontWeight: FontWeight.bold)),
              Obx(() => Row(
                children: [
                  Radio(
                    value: "Male",
                    groupValue: controller.selectedGender.value,
                    onChanged: (val) => controller.selectedGender.value = val.toString(),
                  ),
                  const Text("Male"),
                  Radio(
                    value: "Female",
                    groupValue: controller.selectedGender.value,
                    onChanged: (val) => controller.selectedGender.value = val.toString(),
                  ),
                  const Text("Female"),
                ],
              )),
              _inputField("Address (Optional)", controller.addressController),
              const SizedBox(height: 20),
             Obx(
               () {
                 return     controller.isLoading.value ? const Center(child:  CircularProgressIndicator()) :    CommonButton(onTap:(){
                   if(controller.formKey.currentState!.validate())
                   {
                     controller.addLabour().then((value) {
                       controller.fetchLabours();
                     },);
                   }
                 } ,text: "Add Labour",);
               },
             )

            ],
          ),
        ),
      ),
    );
  }

  Widget _inputField(
      String label,
      TextEditingController ctrl, [
        TextInputType type = TextInputType.text,
        String? Function(String?)? validator,  // nullable validator
      ]) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: TextFormField(
        controller: ctrl,
        keyboardType: type,
        validator: validator,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          filled: true,
          fillColor: Colors.grey.shade100,
        ),
      ),
    );
  }
} 
