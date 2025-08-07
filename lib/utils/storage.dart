import 'package:agro_ganit/models/user/user_profile_model.dart';
import 'package:get_storage/get_storage.dart';
class StorageUtil {
  static final _box = GetStorage();


  static void saveProfile(UserProfile profile) {
    _box.write("userProfile", profile.toJson());
  }

  static UserProfile? getProfile() {
    final data = _box.read("userProfile");
    if (data != null) {
      return UserProfile.fromJson(Map<String, dynamic>.from(data));
    }
    return null;
  }


  static void saveLoginData(Map<String, dynamic> data) {
    _box.write('accessToken', data['access']);
    _box.write('refreshToken', data['refresh']);
    _box.write('userId', data['user_id']);
    _box.write('fullName', data['full_name']);
    _box.write('plan', data['plan']);
  }

  static String? get accessToken => _box.read('accessToken');
  static String? get refreshToken => _box.read('refreshToken');
  static int? get userId => _box.read('userId');
  static String? get fullName => _box.read('fullName');
  static String? get plan => _box.read('plan');

  static void clear() {
    _box.erase();
  }
}
