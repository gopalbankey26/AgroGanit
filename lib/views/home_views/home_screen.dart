import 'package:agro_ganit/controllers/dashboard_controller.dart';
import 'package:agro_ganit/controllers/profile_controller.dart';
import 'package:agro_ganit/utils/app_colors.dart';
import 'package:agro_ganit/views/crop_buyer_ledger_page.dart';
import 'package:agro_ganit/views/home_views/add_expense_view.dart';
import 'package:agro_ganit/views/home_views/add_sale_screen.dart';
import 'package:agro_ganit/views/labour_views/labour_record_ledger_view.dart';
import 'package:agro_ganit/views/plans_view.dart';
import 'package:agro_ganit/views/shop_purchase_ledger_page.dart';
import 'package:agro_ganit/widgets/home_widgets/crop_status_card.dart';
import 'package:agro_ganit/widgets/home_widgets/dashboard_grid.dart';
import 'package:agro_ganit/widgets/home_widgets/recent_activities.dart';
import 'package:agro_ganit/widgets/home_widgets/task_list.dart';
import 'package:agro_ganit/widgets/home_widgets/weather_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'add_crop_screen.dart';


class HomeScreen extends StatelessWidget {

  final DashboardController controller = Get.put(DashboardController());
  final profileController = Get.put(ProfileController());

  HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final formattedDate = DateFormat('EEEE, MMMM dd, yyyy').format(DateTime.now());

    return Scaffold(
      appBar: AppBar(
        title: const Text('Agroganit',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
        leadingWidth: 60,
        leading: Image.asset(
          'assets/images/home_logo.png',
          width: 70,
        ),
        actions: [
          InkWell(
            onTap: () {
              Get.to(()=>PlansView());
            },
            child: Image.asset(
              'assets/images/crown.png',
              width: 20,
            ),
          ),
          const SizedBox(
            width: 20,
          ),          Image.asset(
            'assets/images/notification.png',
            width: 20,
          ),
          const SizedBox(
            width: 20,
          ),
          Image.asset(
            'assets/images/share.png',
            width: 20,
            color: Colors.red,
          ),
          // const Icon(Icons.refresh_sharp),
          const SizedBox(
            width: 25,
          )
        ],
        backgroundColor: Colors.white,
        iconTheme: const IconThemeData(color: Colors.black),
        elevation: 0,
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primary,
        onPressed: () {
          Get.to(()=>AddCropScreen());

        },
        child: Icon(Icons.add,color: AppColors.white,size: 30 ,),
      ),
      backgroundColor: Colors.white,
      body: RefreshIndicator(
        onRefresh: ()=>controller.fetchMyCrops(),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    width: MediaQuery.sizeOf(context).width,
                    height: MediaQuery.sizeOf(context).height * .2,
                    child: Image.asset(
                      'assets/images/banner.jpeg',
                      fit: BoxFit.cover,
                    ),
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        profileController.userName.value ?? '',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          shadows: [
                            Shadow(blurRadius: 4, color: Colors.black),
                          ],
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        formattedDate,
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.white,
                          shadows: [
                            Shadow(blurRadius: 4, color: Colors.black),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 16),

               SizedBox(
                 height: Get.width * .32,
                 child: ListView(

                  scrollDirection: Axis.horizontal,


                  children: [
                    // DashboardGridItem(icon: Icons.add, label: "Add Crop"),
                    DashboardGridItem(icon: Icons.attach_money, label: "Add Expense",onTap: () {
                          Get.to(()=>AddExpensePage());


                    },),
                    SizedBox(width: 10,),
                    DashboardGridItem(icon: Icons.receipt, label: "Add Sale",onTap: () {
                          Get.to(()=>AddSalePage());


                    },),
                    SizedBox(width: 10,),

                    DashboardGridItem(icon: Icons.storefront_outlined, label: "Purchase Party",onTap: () {
                      Get.to(()=>ShopPurchaseLedgerPage());
                    },),
                    SizedBox(width: 10,),

                    DashboardGridItem(icon: Icons.groups_outlined, label: "Labour Recors",onTap: () {
                      Get.to(()=>LabourRecordLedgerView());

                    },),
                    SizedBox(width: 10,),

                    DashboardGridItem(icon: Icons.recycling_outlined, label: "Crop Buyer ",onTap: () {
                      Get.to(()=>CropBuyerLedgerPage());

                    },),
                  ],
                             ),
               ),
              const SizedBox(height: 16),
              const WeatherCard(),
              const SizedBox(height: 16),

            TaskList(),

              const SizedBox(height: 16),
         const     CropStatusCard(),
              const SizedBox(height: 16),

              RecentActivities(recentActivitiesList: controller.recentActivities),


            ],
          ),
        ),
      ),
    );
  }
}