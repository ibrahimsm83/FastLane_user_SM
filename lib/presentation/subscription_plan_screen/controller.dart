

import 'package:get/get.dart';

class SubscriptionPlanController extends GetxController {
  var selectedPlan = 'Monthly'.obs;

  void selectPlan(String plan) {
    selectedPlan.value = plan;
  }
}
