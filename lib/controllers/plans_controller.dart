import 'package:agro_ganit/models/user/plan_model.dart';
import 'package:agro_ganit/utils/api_urls.dart';
import 'package:agro_ganit/utils/storage.dart';
import 'package:get/get.dart';
import '../services/api_service.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';

class PlansController extends GetxController {
  var plans = <PlanModel>[].obs;
  var isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchPlans();
  }

  Future<void> fetchPlans() async {
    try {
      isLoading.value = true;

      final response = await ApiService.get(ApiUrls.plans, token: StorageUtil.accessToken);

      if (response is List) {
        plans.value = response.map((e) => PlanModel.fromJson(e)).toList();
      }

      isLoading.value = false;
    } catch (e) {
      isLoading.value = false;
      Get.snackbar("Error", e.toString());
    }
  }

  Future<void> createPayment(int planId) async {
    try {
      isLoading.value = true;

      final data = {
        "plan_id": planId,
      };

      final response = await ApiService.post(
        ApiUrls.createPayment,
        data,
        token: StorageUtil.accessToken,
      );

      isLoading.value = false;

      final orderId = response['order_id'];
      final razorpayKey = response['razorpay_key'];
      final amount = response['amount'];
      final currency = response['currency'];
      final planName = response['plan_name'];

      print(response);

      // You can now use these values to trigger Razorpay payment gateway
      Get.snackbar("Payment Initiated", "Order created for $planName - ₹$amount");

      openRazorpay(amount: amount,currency: currency,orderId: orderId,planName: planName,razorpayKey: razorpayKey);

      // TODO: Trigger Razorpay UI here (pass orderId, key, etc.)

    } catch (e) {
      isLoading.value = false;
      Get.snackbar("Error", e.toString().replaceAll("Exception: ", ""));
    }
  }



  void openRazorpay({
    required String orderId,
    required String razorpayKey,
    required double amount,
    required String currency,
    required String planName,
  }) {
    Razorpay razorpay = Razorpay();

    var options = {
      'key': razorpayKey,
      'amount': (amount * 100).toInt(), // amount in paisa
      'name': 'AgroGanit',
      'description': planName,
      'order_id': orderId,
      'currency': currency,
      'prefill': {
        'contact': '9999999999',
        'email': 'demo@example.com',
      }
    };

    razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, (PaymentSuccessResponse response) {
      // ✅ Call the next API here
      sendPaymentConfirmation(
        orderId: orderId,
        razorpayKey: razorpayKey,
        amount: amount,
        currency: currency,
        planName: planName,
        signature: response.signature ?? '',
        paymentId: response.paymentId ?? ''
      );
    });

    razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, (PaymentFailureResponse response) {
      Get.snackbar("Payment Failed", "Try again");
    });

    razorpay.open(options);
  }

  Future<void> sendPaymentConfirmation({
    required String orderId,
    required String razorpayKey,
    required double amount,
    required String currency,
    required String planName,
    required String paymentId,
    required String signature,

  }) async {
    try {
      final data = {
        "order_id": orderId,
        "signature":signature,
        "payment_id":paymentId
      };

      final response = await ApiService.post(
       ApiUrls.verifyPayment,
        data,
        token: StorageUtil.accessToken,
      );

      Get.snackbar("Payment Verified", "You are subscribed to $planName");

      // Navigate or update UI
    } catch (e) {
      Get.snackbar("Error", "Verification failed: ${e.toString()}");
    }
  }

}
