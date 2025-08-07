import 'package:agro_ganit/utils/validators.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:agro_ganit/utils/common_textform_field.dart';
import 'package:agro_ganit/utils/common_button.dart';
import 'package:agro_ganit/utils/app_colors.dart';
import 'package:agro_ganit/controllers/auth_controllers/signup_controller.dart';
import 'package:agro_ganit/routes/app_routes.dart';

class SignUpScreen extends StatelessWidget {
  SignUpScreen({super.key});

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
                  color: Colors.white.withOpacity(0.85),
                  borderRadius: BorderRadius.circular(28),
                ),
                child: Form(
                  key: controller.formKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text(
                        "Create Account",
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 24),

                      CommonTextFormField(
                        validator:(value)=> Validators.isName(value),
                        controller: controller.nameController,
                        hintText: 'Full Name',
                        prefixIcon: Icons.person_outline,
                      ),
                      const SizedBox(height: 12),

                      CommonTextFormField(
                        validator:(value)=> Validators.isMobile(value),

                        controller: controller.mobileController,
                        hintText: 'Mobile Number',
                        prefixIcon: Icons.phone_outlined,
                      ),
                      const SizedBox(height: 12),

                      CommonTextFormField(
                        validator:(value)=> Validators.isEmail(value),

                        controller: controller.emailController,
                        hintText: 'Email ID',
                        prefixIcon: Icons.email_outlined,
                      ),
                      const SizedBox(height: 12),


                      CommonTextFormField(
                        controller: controller.referralController,
                        hintText: 'Referral Code (Optional)',
                        prefixIcon: Icons.card_giftcard_outlined,
                      ),
                      const SizedBox(height: 12),

                   const   Row(
                        children: [
                           Icon(Icons.check_circle, size: 16, color: Colors.green),
                           SizedBox(width: 6),
                           Flexible(
                            child: Text.rich(
                              TextSpan(
                                text: 'I agree to the ',
                                children: [
                                  TextSpan(
                                    text: 'Terms & Conditions',
                                    style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold),
                                  ),
                                  TextSpan(text: ' and '),
                                  TextSpan(
                                    text: 'Privacy Policy',
                                    style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold),
                                  ),
                                ],
                              ),
                              style: TextStyle(fontSize: 12),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 20),
                      Obx(() => controller.isLoading.value
                          ? const CircularProgressIndicator()
                          : CommonButton(
                        text: 'Create Account',
                        onTap: controller.createAccount,
                      )),
                      const SizedBox(height: 16),

                      // const Text('OR'),
                      // const SizedBox(height: 16),
                      //
                      // OutlinedButton.icon(
                      //   onPressed: () {
                      //     // Google sign-up logic
                      //   },
                      //   icon: const Icon(Icons.g_mobiledata, size: 28, color: Colors.blue),
                      //   label: const Text(
                      //     'Sign up with Google',
                      //     style: TextStyle(color: Colors.black87),
                      //   ),
                      //   style: OutlinedButton.styleFrom(
                      //     side: const BorderSide(color: Colors.black12),
                      //     padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                      //     backgroundColor: Colors.white,
                      //   ),
                      // ),

                      const SizedBox(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text('Already have an account?'),
                          TextButton(
                            onPressed: () => Get.toNamed(AppRoutes.login),
                            child: const Text(
                              'Login here',
                              style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold),
                            ),
                          ),
                        ],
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
