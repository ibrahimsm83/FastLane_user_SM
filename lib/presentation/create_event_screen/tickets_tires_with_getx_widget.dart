import 'package:fastline_user/export_fastilne_user.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controller/create_event_controller.dart';
import '../../model/ticket_category_model.dart';

class TicketTiersGetXWidget extends StatelessWidget {
  TicketTiersGetXWidget({Key? key}) : super(key: key);

  final CreateEventController controller = Get.put(CreateEventController());

  // final List<String> tiers = ["General", "VIP", "Early Bird"];

  Widget buildTier(TicketCategoryData category) {
    final String title = category.ticketCategory ?? "";
    return Obx(() {
      final selected = controller.selectedTiers.contains(title);
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CheckboxListTile(
            contentPadding: EdgeInsets.zero,
            dense: true,
            activeColor: ColorManager.primary,
            checkColor: Colors.black,
            title: Text(
              title,
              style: getsemiboldStyle(color: Colors.white, fontSize: 12.0),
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
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(
                            hintText: 'Set Pricing',
                            hintStyle: getRegularStyle(
                              color: ColorManager.kWhiteColor,
                            ),
                            filled: true,
                            fillColor: Color(0xFF1E1E1E),
                            prefixIcon: CustomPrefixIcon(
                              iconPath: ImageAssets.kPricing,
                            ),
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
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(
                            hintText: 'Ticket Limits',
                            hintStyle: getRegularStyle(
                              color: ColorManager.kWhiteColor,
                            ),
                            filled: true,
                            fillColor: Color(0xFF1E1E1E),
                            prefixIcon: CustomPrefixIcon(
                              iconPath: ImageAssets.kTicketsLimit,
                            ),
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
                  SizedBox(height: 10.0),
                  CustomeTextFormField(
                    hintText: "Perks (comma separated)",
                    prefixIcon: CustomPrefixIcon(iconPath: ImageAssets.kPerks),
                    onChanged: (val) => controller.setPerks(title, val),
                    // controller: eventNameController,
                    //  validator: (String? val) {
                    //    if (val == null || val.isEmpty) {
                    //      return "Enter Event Name";
                    //    }
                    //    return null;
                    //  },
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
    return Obx(() {

      if (controller.isLoading.value) {
        return const Center(
          child: CircularProgressIndicator(),
        );
      }
      final categories = controller.ticketCategories;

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
            ...categories.map(buildTier).toList(),
          ],
        ),
      );
    });
  }
}
