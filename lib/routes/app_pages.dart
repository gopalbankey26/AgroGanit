import 'package:agro_ganit/views/auth_views/login_screen.dart';
import 'package:agro_ganit/views/auth_views/signup_screen.dart';
import 'package:agro_ganit/views/bottom_bar_views/bottom_nav_bar.dart';
import 'package:agro_ganit/views/home_views/home_screen.dart';

import '../views/auth_views/splash_screen.dart';
import 'app_routes.dart';
import 'package:get/get.dart';

class AppPages {
  static final routes = [
    GetPage(
      name: AppRoutes.splash,
      page: () => SplashScreen(),
    ),
    GetPage(
      name: AppRoutes.home,
      page: () => HomeScreen(),
    ),
    GetPage(
      name: AppRoutes.login,
      page: () => LoginScreen(),
    ),
    GetPage(
      name: AppRoutes.bottom,
      page: () => BottomNavView(),
    ),    GetPage(
      name: AppRoutes.signup,
      page: () => SignUpScreen(),
    ),
  ];
}
