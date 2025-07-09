import 'package:get/get.dart';

class TicketController extends GetxController {
  var generalQty = 0.obs;
  var vipQty = 0.obs;

  double generalPrice = 20.0;
  double vipPrice = 34.0;

  double get totalPrice => (generalQty.value * generalPrice) + (vipQty.value * vipPrice);

  void increaseGeneral() {
    generalQty.value++;
  }

  void decreaseGeneral() {
    if (generalQty.value >= 1) generalQty.value--;
  }

  void increaseVip() {
    vipQty.value++;
  }

  void decreaseVip() {
    if (vipQty.value >= 1) vipQty.value--;
  }
}
