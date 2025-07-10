import 'package:fastline_user/export_fastilne_user.dart';
import 'package:fastline_user/presentation/buy_tickets_screen/controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
// import 'ticket_controller.dart';

class BuyTicketScreen extends StatelessWidget {
  final TicketController controller = Get.put(TicketController());

  BuyTicketScreen({super.key});

  List<String> perks = [
    "Free Welcome Drink",
    "Complimentary Snacks",
    "Free Coat Check",
    "Free Access to VIP Dance Floor (limited time)",
  ];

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
        title: Text(
          "Buy Ticket",
          style: getboldStyle(color: ColorManager.kWhiteColor, fontSize: 18),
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
              style: getboldStyle(
                color: ColorManager.kWhiteColor,
                fontSize: 18,
              ),
            ),
            SizedBox(height: 30),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          "General",
                          style: getboldStyle(
                            color: ColorManager.kWhiteColor,
                            fontSize: 18,
                          ),
                        ),
                        SizedBox(width: 5.0),
                        InkWell(
                          onTap: () {
                            showDialog(
                              context: context,
                              builder: (_) => const TicketInfoDialog(
                                title: "General",
                                totalTickets: '100',
                                remainingTickets: '60',
                              ),
                            );
                            // showDialog(
                            //   context: context,
                            //   builder:
                            //       (_) => Padding(
                            //         padding: const EdgeInsets.symmetric(
                            //           horizontal: 21.0,
                            //         ),
                            //         child: Dialog(
                            //           backgroundColor: Colors.black,
                            //           shape: RoundedRectangleBorder(
                            //             borderRadius: BorderRadius.circular(25),
                            //             side: const BorderSide(
                            //               color: Colors.amber,
                            //               width: 1,
                            //             ),
                            //           ),
                            //           child: Padding(
                            //             padding: const EdgeInsets.symmetric(
                            //               horizontal: 20,
                            //               vertical: 24,
                            //             ),
                            //             child: Column(
                            //               mainAxisSize: MainAxisSize.min,
                            //               children: [
                            //                 // Close button (top right)
                            //                 Align(
                            //                   alignment: Alignment.topRight,
                            //                   child: GestureDetector(
                            //                     onTap:
                            //                         () =>
                            //                             Navigator.of(
                            //                               context,
                            //                             ).pop(),
                            //                     child: const Icon(
                            //                       Icons.close,
                            //                       color: Colors.white,
                            //                     ),
                            //                   ),
                            //                 ),
                            //
                            //                 //  const SizedBox(height: 12),
                            //
                            //                 // Icon in circle
                            //                 Icon(
                            //                   Icons.info_outlined,
                            //                   color: ColorManager.primary,
                            //                 ),
                            //                 const SizedBox(height: 20),
                            //                 _buildTicketRow(
                            //                   "Total Tickets",
                            //                   "100",
                            //                 ),
                            //                 _buildTicketRow(
                            //                   "Remaining Tickets",
                            //                   "60",
                            //                 ),
                            //                 // Perks Heading
                            //                 Align(
                            //                   alignment: Alignment.centerLeft,
                            //                   child: Text(
                            //                     "Perks",
                            //                     style: TextStyle(
                            //                       color: Colors.amber,
                            //                       fontSize: 18,
                            //                       fontWeight: FontWeight.bold,
                            //                     ),
                            //                   ),
                            //                 ),
                            //
                            //                 const SizedBox(height: 8),
                            //                 // Perks List
                            //                 Column(
                            //                   crossAxisAlignment:
                            //                       CrossAxisAlignment.start,
                            //                   children:
                            //                       perks
                            //                           .map(
                            //                             (perk) => Padding(
                            //                               padding:
                            //                                   const EdgeInsets.symmetric(
                            //                                     vertical: 4.0,
                            //                                   ),
                            //                               child: Row(
                            //                                 children: [
                            //                                   const Icon(
                            //                                     Icons.check,
                            //                                     color:
                            //                                         Colors
                            //                                             .amber,
                            //                                     size: 16,
                            //                                   ),
                            //                                   const SizedBox(
                            //                                     width: 8,
                            //                                   ),
                            //                                   Expanded(
                            //                                     child: Text(
                            //                                       perk,
                            //                                       style: const TextStyle(
                            //                                         color:
                            //                                             Colors
                            //                                                 .white,
                            //                                         fontSize:
                            //                                             14,
                            //                                       ),
                            //                                     ),
                            //                                   ),
                            //                                 ],
                            //                               ),
                            //                             ),
                            //                           )
                            //                           .toList(),
                            //                 ),
                            //
                            //                 const SizedBox(height: 24),
                            //                 // Title
                            //
                            //                 // const SizedBox(height: 8),
                            //
                            //                 // Message
                            //                 // Text(
                            //                 //   "dfskdsjlf",
                            //                 //   style: getRegularStyle(
                            //                 //     color:
                            //                 //         ColorManager
                            //                 //             .kSubtitleTextColor,
                            //                 //   ),
                            //                 //   textAlign: TextAlign.center,
                            //                 // ),
                            //
                            //                 // const SizedBox(height: 24),
                            //               ],
                            //             ),
                            //           ),
                            //         ),
                            //       ),
                            // );
                          },
                          child: Icon(
                            Icons.info_outlined,
                            color: ColorManager.primary,
                            size: 16,
                          ),
                        ),
                      ],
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
                    Row(
                      children: [
                        Text(
                          "VIP",
                          style: getboldStyle(
                            color: ColorManager.kWhiteColor,
                            fontSize: 18,
                          ),
                        ),
                        SizedBox(width: 5.0),
                        InkWell(
                          onTap: (){
                            showDialog(
                                context: context,
                                builder: (_) =>   TicketInfoDialog(
                                  title: "VIP",
                              totalTickets: '100',
                              remainingTickets: '60',
                              perks: ["Free Welcome Drink",
                                "Complimentary Snacks",
                                "Free Coat Check",
                                "Free Access to VIP Dance Floor (limited time)",],
                            ),);
                          },
                          child: Icon(
                            Icons.info_outlined,
                            color: ColorManager.primary,
                            size: 16,
                          ),
                        ),
                      ],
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
                    CustomSnacksBar.showSnackBar(
                      context,
                      "Stripe Integration InProcess",
                      icon: Icon(
                        Icons.check,
                        color: ColorManager.kWhiteColor,
                      ),
                    );
                    // if (_formKey.currentState!.validate()) {
                    // Get.toNamed(AppRoutes.kBuyTicketScreen);
                    // }
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTicketRow(String key, String value) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            key,
            style: getsemiboldStyle(
              color: ColorManager.kWhiteColor,
              fontSize: 14,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(width: 20),
          Flexible(
            child: Text(
              value,
              style: getsemiboldStyle(
                color: ColorManager.kWhiteColor,
                fontSize: 14,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}
