import 'package:agro_ganit/routes/app_pages.dart';
import 'package:agro_ganit/routes/app_routes.dart';
import 'package:agro_ganit/views/auth_views/splash_screen.dart';
import 'package:agro_ganit/views/bottom_bar_views/bottom_nav_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init(); // initialize GetStorage
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      getPages: AppPages.routes,
      home: SplashScreen(),
      // initialRoute: AppRoutes.home,
    );
  }
}