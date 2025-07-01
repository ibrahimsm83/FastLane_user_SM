import 'package:fastline_user/export_fastilne_user.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TicketDetailsScreen extends StatelessWidget {
  const TicketDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final Map<String, dynamic> ticket = Get.arguments;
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
          "Tickets",
          style: getboldStyle(color: ColorManager.kWhiteColor, fontSize: 18),
        ),
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              border: Border.all(color: ColorManager.primary),
              borderRadius: BorderRadius.circular(25),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(25),
              child: ClipPath(
                clipper: TicketClipper(),
                child: Container(
                  color: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Dummy QR or Image
                      Icon(Icons.qr_code_2, size: 200),
                      const SizedBox(height: 10),
                      Text(
                        ticket['title'],
                        //'Oliver Tree Concert: Hungary',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          color: Colors.black,
                        ),
                      ),
                      const SizedBox(height: 12),
                      const Divider(thickness: 1, color: Colors.black12),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 12,
                        ),
                        child: Column(
                          children: [
                            rowItem(
                              'Date',
                              'Time',
                              ticket['date'],
                              ticket['time'],
                            ),
                            SizedBox(height: 10.0),
                            rowItem(
                              'Venue',
                              'Ticket',
                              ticket['venue'],
                              ticket['ticket'],
                            ),
                            SizedBox(height: 10.0),
                            rowItem(
                              'Perks',
                              '',
                              'Complementary Two Glass Drink',
                              '',
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget rowItem(String key1, String key2, String value1, String value2) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(key1, style: getRegularStyle(color: Colors.grey)),
            Text(
              value1,
              style: getboldStyle(color: ColorManager.kBlackColor),
            ),
          ],
        ),

        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(key2, style: getRegularStyle(color: Colors.grey)),
            Text(
              value2,
              style: getboldStyle(color: ColorManager.kBlackColor),
            ),
          ],
        ),
      ],
    );
  }

  // static Widget rowItem(String title, String value) {
  //   return Padding(
  //     padding: const EdgeInsets.symmetric(vertical: 4),
  //     child: Row(
  //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //       children: [
  //         Text(
  //           title,
  //           style: const TextStyle(color: Colors.black54, fontSize: 14),
  //         ),
  //         Text(
  //           value,
  //           style: const TextStyle(
  //             color: Colors.black,
  //             fontWeight: FontWeight.w500,
  //           ),
  //         ),
  //       ],
  //     ),
  //   );
  // }
}
