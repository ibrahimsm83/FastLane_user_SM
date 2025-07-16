import 'package:fastline_user/export_fastilne_user.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../resources/color_manager.dart';
import 'controller.dart';

class TicketTiersGetXWidget extends StatelessWidget {
  TicketTiersGetXWidget({Key? key}) : super(key: key);

  final CreateEventController controller = Get.put(CreateEventController());

  final List<String> tiers = ["General", "VIP", "Early Bird"];

  Widget buildTier(String title) {
    return Obx(() {
      final selected = controller.selectedTiers.contains(title);
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CheckboxListTile(
            contentPadding: EdgeInsets.zero,
            dense: true,
            activeColor: Colors.yellow,
            checkColor: Colors.black,
            title: Text(
              title,
              style: getsemiboldStyle(color: Colors.white,fontSize: 12.0),
            ),
            value: selected,
            onChanged: (val) => controller.toggleTier(title, val ?? false),
            controlAffinity: ListTileControlAffinity.leading,
          ),
          if (selected)
            Padding(
              padding: EdgeInsets.only(left: 32.0, bottom: 12),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          style: TextStyle(color: Colors.white),
                          decoration: InputDecoration(
                            hintText: 'Set Pricing',
                            hintStyle: TextStyle(color: Colors.grey),
                            filled: true,
                            fillColor: Color(0xFF1E1E1E),
                            prefixIcon: Icon(Icons.attach_money, color:ColorManager.primary),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(6),
                              borderSide: BorderSide.none,
                            ),
                          ),
                          onChanged: (val) => controller.setPricing(title, val),
                        ),
                      ),
                      SizedBox(width: 12),
                      Expanded(
                        child: TextFormField(
                          style: TextStyle(color: Colors.white),
                          decoration: InputDecoration(
                            hintText: 'Ticket Limits',
                            hintStyle: TextStyle(color: Colors.grey),
                            filled: true,
                            fillColor: Color(0xFF1E1E1E),
                            prefixIcon: Icon(Icons.confirmation_num, color: ColorManager.primary),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(6),
                              borderSide: BorderSide.none,
                            ),
                          ),
                          onChanged: (val) => controller.setLimit(title, val),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            )
          else
            SizedBox(height: 12),
        ],
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 21.0),
      color: ColorManager.kAppBlackColor,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Ticket Tiers",
            style: getboldStyle(color: Colors.white, fontSize: 16),
          ),
          SizedBox(height: 12),
          ...tiers.map(buildTier).toList(),
          Container(
            margin: EdgeInsets.only(top: 8),
            padding: EdgeInsets.symmetric(vertical: 14),
            decoration: BoxDecoration(
               color: Color(0xFF1E1E1E),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.star, color: Colors.amber),
                SizedBox(width: 6),
                Text(
                  'Perks',
                  style: TextStyle(color: Colors.grey),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
