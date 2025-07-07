import 'package:fastline_user/export_fastilne_user.dart';
import 'package:fastline_user/presentation/buy_tickets_screen/controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
// import 'ticket_controller.dart';

class BuyTicketScreen extends StatelessWidget {
  final TicketController controller = Get.put(TicketController());

  BuyTicketScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.kAppBlackColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
            decoration: BoxDecoration(
              color: ColorManager.kHintTextColor,
              shape: BoxShape.circle,
            ),
            child: IconButton(
              onPressed: () => Get.back(),
              icon: Icon(Icons.arrow_back_ios_sharp, color: Colors.white),
            ),
          ),
        ),
        title:  Text(
         "Buy Ticket",
          style:getboldStyle(color: ColorManager.kWhiteColor,fontSize: 18),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Ticket Tier Selection
            Text(
              'Select Ticket Tier',
              style: getboldStyle(color: ColorManager.kWhiteColor,fontSize: 18),
            ),
            SizedBox(height: 30),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "General",
                      style: getboldStyle(
                        color: ColorManager.kWhiteColor,
                        fontSize: 18,
                      ),
                    ),
                    Text(
                      "\$20.00",
                      style: getRegularStyle(color: Colors.white, fontSize: 14),
                    ),
                  ],
                ),
                Obx(
                  () => Row(
                    children: [
                      InkWell(
                        onTap: controller.decreaseGeneral,
                        child: Container(
                          height: 30,
                          width: 30,
                          decoration: BoxDecoration(
                            border: Border.all(color: ColorManager.primary),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(Icons.remove, color: Colors.white),
                        ),
                      ),

                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 30,
                          vertical: 10,
                        ),
                        child: Text(
                          controller.generalQty.value.toString().padLeft(
                            2,
                            '0',
                          ),
                          style: getsemiboldStyle(
                            color: Colors.white,
                            fontSize: 18,
                          ),
                        ),
                      ),
                      InkWell(
                        onTap: controller.increaseGeneral,
                        child: Container(
                          height: 30,
                          width: 30,
                          decoration: BoxDecoration(
                            border: Border.all(color: ColorManager.primary),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(Icons.add, color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "VIP",
                      style: getboldStyle(
                        color: ColorManager.kWhiteColor,
                        fontSize: 18,
                      ),
                    ),
                    Text(
                      "\$34.00",
                      style: getRegularStyle(color: Colors.white, fontSize: 14),
                    ),
                  ],
                ),
                Row(
                  children: [
                    InkWell(
                      onTap: controller.decreaseVip,
                      child: Container(
                        height: 30,
                        width: 30,
                        decoration: BoxDecoration(
                          border: Border.all(color: ColorManager.primary),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(Icons.remove, color: Colors.white),
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 30,
                        vertical: 10,
                      ),
                      child: Obx(
                        () => Text(
                          controller.vipQty.value.toString().padLeft(2, '0'),
                          style: getsemiboldStyle(
                            color: Colors.white,
                            fontSize: 18,
                          ),
                        ),
                      ),
                    ),
                    InkWell(
                      onTap: controller.increaseVip,
                      child: Container(
                        height: 30,
                        width: 30,
                        decoration: BoxDecoration(
                          border: Border.all(color: ColorManager.primary),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(Icons.add, color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: 50),
            // Price Display
            Obx(
              () => Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Total Price:',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    '\$\t${controller.totalPrice.toStringAsFixed(2)}',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            Spacer(),

            // Buy Now Button
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 21,
                  vertical: 10.0,
                ),
                child: CustomButton(
                  text: 'Buy Tickets',
                  onTap: () {
                    // if (_formKey.currentState!.validate()) {
                    // Get.toNamed(AppRoutes.kBuyTicketScreen);
                    // }
                  },
                ),
              ),
            ),
            // SizedBox(
            //   width: double.infinity,
            //   child: ElevatedButton(
            //     style: ElevatedButton.styleFrom(
            //       padding: EdgeInsets.symmetric(vertical: 15),
            //       backgroundColor: Colors.yellow,
            //       shape: RoundedRectangleBorder(
            //         borderRadius: BorderRadius.circular(30),
            //       ),
            //     ),
            //     onPressed: () {
            //       // Handle Buy Action
            //       Get.snackbar(
            //         'Success',
            //         'Tickets purchased successfully!',
            //         backgroundColor: Colors.green,
            //         colorText: Colors.white,
            //       );
            //     },
            //     child: Text(
            //       'Buy Now',
            //       style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
            //     ),
            //   ),
            // ),
          ],
        ),
      ),
    );
  }
}
