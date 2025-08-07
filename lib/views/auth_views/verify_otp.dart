import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import '../../controllers/auth_controllers/signup_controller.dart';
import '../../utils/common_textform_field.dart';
import '../../utils/common_button.dart';
import '../../utils/validators.dart';
import '../../utils/app_colors.dart';
import '../../routes/app_routes.dart';

class VerifyOtpScreen extends StatelessWidget {
  VerifyOtpScreen({super.key});

  final SignUpController controller = Get.put(SignUpController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              'assets/images/background.png',
              fit: BoxFit.fill,
            ),
          ),
          Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.9),
                  borderRadius: BorderRadius.circular(28),
                ),
                child: Form(
                  key: controller.formKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text(
                        "Verify OTP",
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                      // const SizedBox(height: 24),
                      // //
                      // CommonTextFormField(
                      //   controller: controller.emailController,
                      //   hintText: 'Email',
                      //   prefixIcon: Icons.email_outlined,
                      //   validator: (v) => Validators.isEmail(v),
                      // ),
                      const SizedBox(height: 12),

                      PinCodeTextField(
                        appContext: context,
                        length: 6,
                        obscureText: false,
                        animationType: AnimationType.fade,
                        keyboardType: TextInputType.number,
                        textStyle: const TextStyle(fontWeight: FontWeight.bold),
                        pinTheme: PinTheme(
                          shape: PinCodeFieldShape.box,
                          borderRadius: BorderRadius.circular(5),
                          fieldHeight: 50,
                          fieldWidth: 40,
                          activeFillColor: Colors.white,
                          selectedFillColor: Colors.white,
                          inactiveFillColor: Colors.white,
                          activeColor: AppColors.primary,
                          selectedColor: AppColors.primary,
                          inactiveColor: Colors.grey,
                        ),
                        animationDuration: const Duration(milliseconds: 300),
                        enableActiveFill: true,
                        onChanged: (value) {
                          controller.otpCode.value = value;
                        },
                        validator: (value) {
                          if (value == null || value.length != 6) {
                            return "Enter 6 digit OTP";
                          }
                          return null;
                        },
                      ),

                      const SizedBox(height: 20),

                      Obx(() => controller.isLoading.value
                          ? const CircularProgressIndicator()
                          : CommonButton(
                        text: 'Verify OTP',
                        onTap: controller.verifyOtp,
                      )),


                      const SizedBox(height: 16),

                      TextButton(
                        onPressed: () {
                          Get.back();
                        },
                        child: const Text(
                          "Back to Signup",
                          style: TextStyle(
                            color: AppColors.primary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
