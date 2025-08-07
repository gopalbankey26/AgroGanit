
import 'package:agro_ganit/controllers/auth_controllers/login_controller.dart';
import 'package:agro_ganit/routes/app_routes.dart';
import 'package:agro_ganit/utils/app_colors.dart';
import 'package:agro_ganit/utils/common_button.dart';
import 'package:agro_ganit/utils/common_textform_field.dart';
import 'package:agro_ganit/utils/validators.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  final LoginController controller = Get.put(LoginController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background Image
          Positioned.fill(
            child: Image.asset(
              'assets/images/background.png',
              fit: BoxFit.fill,
            ),
          ),

          // Foreground login card
          Center(
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 24),
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.85),
                borderRadius: BorderRadius.circular(28),
              ),
              child: Form(
                key:  controller.formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      "Login",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 24),
                    CommonTextFormField(
                      controller: controller.emailController,
                      hintText: 'Email address',
                      prefixIcon: Icons.email_outlined,
                      validator: (value) => Validators.isEmail(value),
                    ),
                    const SizedBox(height: 16),
                    CommonTextFormField(
                      controller: controller.passwordController,
                      hintText: 'Password',
                      prefixIcon: Icons.lock_outline,
                      obscureText: true,
                      validator: (value) => Validators.isPassword(value),
                    ),
                    const SizedBox(height: 8),
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: () {
                          // Add forgot password action
                        },
                        child: const Text("Forgot password?",style: TextStyle(color: AppColors.black),),
                      ),
                    ),
                    const SizedBox(height: 8),
              Obx(() {
                return     controller.isLoading.value ? const CircularProgressIndicator() :   CommonButton(
                  text: 'Continue',
                  onTap: () {

                    controller.login();

                  },
                );
              },),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text("Don't have an account?"),
                        TextButton(
                          onPressed: () => Get.toNamed(AppRoutes.signup),
                          child: const Text(
                              "Sign up",
                            style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                    )
                    // const Text("Don't have an account?"),
                    // TextButton(
                    //   onPressed: () {
                    //     Get.toNamed(AppRoutes.signup);
                    //     // Navigate to sign up
                    //   },
                    //   child: const Text(
                    //     "Sign up",
                    //     style: TextStyle(
                    //       fontWeight: FontWeight.bold,
                    //       color: Colors.black87,
                    //     ),
                    //   ),
                    // )
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
