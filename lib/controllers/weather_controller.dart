import 'package:agro_ganit/models/wearher_model.dart';
import 'package:agro_ganit/utils/snack_bar.dart';
import 'package:agro_ganit/utils/storage.dart';
import 'package:get/get.dart';
import 'package:geolocator/geolocator.dart';

import '../services/api_service.dart';
import 'package:permission_handler/permission_handler.dart'; // ✅ Add this

class WeatherController extends GetxController {
  var isLoading = false.obs;
  var weather = WeatherModel().obs;

  Future<void> fetchWeather() async {
    try {
      isLoading.value = true;

      // ✅ Request location permission
      var permission = await Permission.location.request();

      if (!permission.isGranted) {
        SnackbarUtil.error("Permission Denied", "Location permission is required to fetch weather data.");
        return;
      }

      // ✅ Ensure location services are enabled
      bool isLocationEnabled = await Geolocator.isLocationServiceEnabled();
      if (!isLocationEnabled) {
        SnackbarUtil.error("Location Disabled", "Please enable location services.");
        return;
      }

      // ✅ Get current location
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      final url =
          "account/weather/?lat=${position.latitude}&lon=${position.longitude}";

      final response = await ApiService.get(
        url,
        token: StorageUtil.accessToken,
      );

      if (response != null && response is Map<String, dynamic>) {
        weather.value = WeatherModel.fromJson(response);
      } else {
        SnackbarUtil.error("Error", "Unexpected weather data format");
      }
    } catch (e) {
      SnackbarUtil.error("Error", e.toString().replaceAll("Exception: ", ""));
    } finally {
      isLoading.value = false;
    }
  }
}
