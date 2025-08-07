import 'package:agro_ganit/controllers/weather_controller.dart';
import 'package:agro_ganit/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class WeatherCard extends StatelessWidget {
  const WeatherCard({super.key});

  @override
  Widget build(BuildContext context) {
    final WeatherController controller = Get.put(WeatherController());

    // Fetch weather on widget load
    controller.fetchWeather();

    return Obx(() {
      if (controller.isLoading.value) {
        return const Center(child: CircularProgressIndicator());
      }

      final weather = controller.weather.value;
      return Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [BoxShadow(color: Colors.grey.shade400, blurRadius: 4)],
        ),
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Today's Weather", style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 5),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: const BoxDecoration(shape: BoxShape.circle),
                      child: const Icon(Icons.wb_sunny_outlined, size: 24, color: Colors.orange),
                    ),
                    const SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("${weather.temperature?.toStringAsFixed(1) ?? '--'}°C",
                            style: const TextStyle(fontSize: 18)),
                        Text(
                          weather.condition ?? '',
                          style: const TextStyle(fontSize: 12, color: AppColors.lightGrey),
                        ),
                      ],
                    )
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text("Humidity: ${weather.humidity ?? '--'}%",
                        style: const TextStyle(fontSize: 12, color: AppColors.lightGrey)),
                    Text("Wind: ${weather.wind?.toStringAsFixed(1) ?? '--'} km/h",
                        style: const TextStyle(fontSize: 12, color: AppColors.lightGrey)),
                  ],
                )
              ],
            ),
          ],
        ),
      );
    });
  }
}
