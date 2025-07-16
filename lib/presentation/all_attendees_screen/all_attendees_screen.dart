import 'package:fastline_user/export_fastilne_user.dart';
import 'package:fastline_user/presentation/all_attendees_screen/controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';



class AllAttendeesScreen extends StatelessWidget {
  final AttendeesController controller = Get.put(AttendeesController());

  AllAttendeesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:ColorManager.kAppBlackColor,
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
          "All Attendees",
          style: getboldStyle(color: ColorManager.kWhiteColor, fontSize: 18),
        ),
        centerTitle: true,
      ),

      body: Column(
        children: [
          // Search Field
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: TextField(
              onChanged: (val) => controller.searchQuery.value = val,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: 'Search for clubs',
                hintStyle: const TextStyle(color: Colors.grey),
                prefixIcon: const Icon(Icons.search, color: Colors.grey),
                filled: true,
                fillColor: const Color(0xFF1B1E14),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(vertical: 0),
              ),
            ),
          ),
          const SizedBox(height: 8),
          // List
          Expanded(
            child: Obx(() => ListView.separated(
              separatorBuilder: (context,i)=>SizedBox(height: 15.0),
              itemCount: controller.filteredAttendees.length,
              itemBuilder: (context, index) {
                final attendee = controller.filteredAttendees[index];
                return _buildAttendeeTile(context, attendee);
              },
            )),
          ),
        ],
      ),
    );
  }

  Widget _buildAttendeeTile(BuildContext context, Attendee attendee) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Row(
        children: [
          // Avatar
          CircleAvatar(
            radius: 28,
            backgroundImage: NetworkImage(attendee.imageUrl),
          ),
          const SizedBox(width: 12),
          // Name + Tier
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                attendee.name,
                style:  getboldStyle(
                  color: Colors.white,
                  fontSize: 15,
                ),
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  SvgPicture.asset(
                   ImageAssets.kFreeEntry,
                    width: 16,
                    colorFilter: const ColorFilter.mode(Color(0xFFE6C64B), BlendMode.srcIn),
                  ),
                  const SizedBox(width: 4),
                  Text(
                    attendee.tier,
                    style: getmediumStyle(
                      color:Colors.white60,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
