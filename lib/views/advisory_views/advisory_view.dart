
import 'package:agro_ganit/controllers/advisory_controller.dart';
import 'package:agro_ganit/widgets/advisory_widgets/advisory_stat_card.dart';
import 'package:agro_ganit/widgets/advisory_widgets/contact_card.dart';
import 'package:agro_ganit/widgets/advisory_widgets/fertilizer_shop_card.dart';
import 'package:agro_ganit/widgets/advisory_widgets/weather_alert_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class AdvisoryView extends StatelessWidget {
  final AdvisoryController controller = Get.put(AdvisoryController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F9F9),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        // centerTitle: true,
        leading: Image.asset(
          'assets/images/home_logo.png',
          width: 70,
        ),
        title: const Text("Advisory",),
        automaticallyImplyLeading: false,
        // leading: const Icon(Icons.arrow_back, color: Colors.white),
        // actions: [
        //   IconButton(
        //     icon: const Icon(Icons.notifications_none, color: Colors.white),
        //     onPressed: () {},
        //   ),
        // ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Crop Dropdown and Search Bar
            Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 0),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: DropdownButton<String>(
                      value: controller.currentCrop.value,
                      icon: const Icon(Icons.arrow_drop_down),
                      padding: EdgeInsets.zero,

                      underline: const SizedBox(),
                      items: ['Wheat', 'Rice', 'Corn']
                          .map((crop) => DropdownMenuItem(

                                value: crop,
                                child: Text(crop),
                              ))
                          .toList(),
                      onChanged: (value) => controller.currentCrop.value = value!,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Container(
                      height: 42,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: "Search by location",
                          prefixIcon: const Icon(Icons.search),
                          border: InputBorder.none,
                          contentPadding: const EdgeInsets.symmetric(vertical: 10),
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),

            // Weather Alert
            const WeatherAlertCard(),

            // Advisory Stats
            Padding(
              padding: const EdgeInsets.all(12),
              child: Obx(() {

                if (controller.advisoryCounts.isEmpty) {
                  return const Center(child: CircularProgressIndicator());
                }

                final colors = [Colors.green, Colors.red, Colors.blue];

                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: List.generate(
                    controller.advisoryCounts.length,
                        (index) {
                      final data = controller.advisoryCounts[index];
                      return AdvisoryStatCard(
                        count: data.count.toString(),
                        label: data.title ?? '',
                        color: colors[index % colors.length], // Fixed 3 colors
                      );
                    },
                  ),
                );
              }),
            ),



            // Map with Distance Range
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 12),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 4,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text("Agricultural Services", style: TextStyle(fontWeight: FontWeight.bold)),
                      TextButton(onPressed: () {}, child: const Text("Map | List")),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Container(
                    height: 150,
                    width: double.infinity,
                    color: Colors.grey[300],
                    child: const Center(child: Text("Map Placeholder")),
                  ),
                  Obx(() => Column(
                        children: [
                          const SizedBox(height: 10),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text("Distance Range"),
                              Text("${controller.distance.value.toInt()} km"),
                            ],
                          ),
                          Slider(
                            value: controller.distance.value,
                            min: 10,
                            max: 100,
                            divisions: 9,
                            label: "${controller.distance.value.toInt()} km",
                            onChanged: (val) => controller.distance.value = val,
                          ),
                        ],
                      )),
                ],
              ),
            ),

            // Important Contacts Title
            const Padding(
              padding: EdgeInsets.fromLTRB(12, 18, 12, 8),
              child: Text("Important Contacts", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ),

            // Field Advisors
            Obx(() {
              final list = controller.advisoryContacts;

              if (list.isEmpty) {
                return const Center(child: CircularProgressIndicator());
              }

              return ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: list.length,
                itemBuilder: (_, index) {
                  return ContactCard(
                    contact: list[index],
                    isDepartment: false, // or true based on logic
                  );
                },
              );
            }),



            // Fertilizer Shops
            // Fertilizer Shops
            const Padding(
              padding: EdgeInsets.fromLTRB(12, 18, 12, 8),
              child: Text("Authorized Fertilizer Shops", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ),

            Obx(() {
              final shops = controller.advisoryShops;

              if (shops.isEmpty) {
                return const Center(child: CircularProgressIndicator());
              }

              return ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: shops.length,
                itemBuilder: (_, index) {
                  final shop = shops[index];
                  return FertilizerShopCard(
                    name: shop.name ?? '',
                    address: shop.location ?? '',
                    timing: shop.hours ?? '',
                    products: shop.products ?? '',
                    contact: shop.contactNumber ?? '',
                  );
                },
              );
            }),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
