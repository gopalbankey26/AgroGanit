import 'package:agro_ganit/models/user/user_profile_model.dart';
import 'package:agro_ganit/utils/storage.dart';
import 'package:get/get.dart';

class ProfileController extends GetxController {
  var userName = "".obs;
  var location = "".obs;
  var email = "".obs;
  var phone = "".obs;
  var dob = "15 August 1995".obs;


  var orders = 42.obs;
  var points = "12.5k".obs;
  var rating = 4.8.obs;

  var language = "".obs;
  var timeZone = "".obs;
  var membershipPlan = "".obs;
  var membershipStatus = "Active".obs;
  var membershipValidTill = "June 14, 2026".obs;

  var taskReminder = false.obs;
  var advisoryAlerts = false.obs;
  var autoSync = false.obs;

  var syncOnWifi = true.obs;
  var lastBackup = "June 14, 2025 at 10:23 AM".obs;



  @override
  void onInit() {
    super.onInit();
    loadProfileFromStorage();
  }

  void loadProfileFromStorage() {
    final UserProfile? profile = StorageUtil.getProfile();
    if (profile != null) {
      userName.value = profile.fullName ?? '';
      location.value = profile.location ?? '';
      email.value = profile.email ?? '';
      phone.value = profile.mobile ?? '';
      // dob.value = profile.dob;

      // orders.value = profile.orders;
      // points.value = profile.points;
      // rating.value = profile.rating;

      language.value = profile.language ?? ' ';
      // timeZone.value = profile.timeZone ?? '';
      membershipPlan.value = profile.plan ?? '';
      // membershipStatus.value = profile.membershipStatus;
      // membershipValidTill.value = profile.membershipValidTill;

      taskReminder.value = profile.pushNotification ?? false;
      advisoryAlerts.value = profile.advisoryAlert ?? false;
      autoSync.value = profile.autoBackup ?? false;

      // syncOnWifi.value = profile.syncOnWifi;
      // lastBackup.value = profile.lastBackup;
    }
  }
}
