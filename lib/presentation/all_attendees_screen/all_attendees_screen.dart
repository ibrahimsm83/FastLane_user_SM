import 'package:cached_network_image/cached_network_image.dart';
import 'package:fastline_user/export_fastilne_user.dart';
import 'package:fastline_user/presentation/all_attendees_screen/controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import '../../controller/event_attendency_controller.dart';
import '../../model/attendence_model.dart';

class AllAttendeesScreen extends StatefulWidget {
  int eventId;

  AllAttendeesScreen({super.key})  : eventId = Get.arguments?['eventID'] ?? 0;

  @override
  State<AllAttendeesScreen> createState() => _AllAttendeesScreenState();
}

class _AllAttendeesScreenState extends State<AllAttendeesScreen> {
   final EventAttendencyController controller = Get.put(EventAttendencyController());
   final splashController = Get.find<SplashController>();

   @override
  void initState() {
  controller.fetchAttendees(widget.eventId);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.kAppBlackColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
            decoration: BoxDecoration(
              color: ColorManager.kHintTextColor,
              shape: BoxShape.circle,
            ),
            child: IconButton(
              onPressed: Get.back,
              icon: const Icon(Icons.arrow_back_ios_sharp, color: Colors.white),
            ),
          ),
        ),
        title: Text(
          "All Attendees",
          style: getboldStyle(
            color: ColorManager.kWhiteColor,
            fontSize: 18,
          ),
        ),
        centerTitle: true,
      ),

      body: Column(
        children: [
          // 🔍 Search Field
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: TextField(
              onChanged: (val) => controller.searchQuery.value = val.trim(),
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: 'Search for attendees...',
                hintStyle: const TextStyle(color: Colors.grey),
                prefixIcon: const Icon(Icons.search, color: Colors.grey),
                filled: true,
                fillColor: const Color(0xFF1B1E14),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 0),
              ),
            ),
          ),

          const SizedBox(height: 8),

          // 📋 Attendee List / Empty State / Loader
          Expanded(
            child: Obx(() {
              if (controller.isLoading.value) {
                return const Center(
                  child: SizedBox(),
                );
              }

              if (controller.filteredAttendees.isEmpty) {
                return const Center(
                  child: Text(
                    "No attendees found",
                    style: TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                );
              }

              return ListView.separated(
                padding: const EdgeInsets.symmetric(vertical: 8),
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemCount: controller.filteredAttendees.length,
                itemBuilder: (context, index) {
                  final attendee = controller.filteredAttendees[index];
                  return _buildAttendeeTile(attendee);
                },
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildAttendeeTile(Attendee attendee) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20.0),
          color: ColorManager.textInputColor,
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: [
              // 🖼 Avatar
              CircleAvatar(
                radius: 28,
                backgroundColor: Colors.grey.shade800,
                child: ClipOval(
                  child: (attendee.userImage != null && attendee.userImage!.isNotEmpty)
                      ? CachedNetworkImage(
                    imageUrl: '${splashController.imageBaseUrl.value}${attendee.userImage!}',
                    fit: BoxFit.cover,
                    width: 56,
                    height: 56,
                    placeholder: (context, url) => const Center(
                      child: CircularProgressIndicator(strokeWidth: 1.5),
                    ),
                    errorWidget: (context, url, error) => const Icon(
                      Icons.person,
                      color: Colors.white54,
                      size: 32,
                    ),
                  )
                      : const Icon(
                    Icons.person,
                    color: Colors.white54,
                    size: 32,
                  ),
                ),
              ),

              const SizedBox(width: 12),
              // 👤 Name + Tier
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      attendee.userName??'',
                      style: getboldStyle(
                        color: Colors.white,
                        fontSize: 15,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        SvgPicture.asset(
                          ImageAssets.kFreeEntry,
                          width: 16,
                          colorFilter: const ColorFilter.mode(
                            Color(0xFFE6C64B),
                            BlendMode.srcIn,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          attendee.ticketTier?.capitalizeFirst??'',
                          style: getmediumStyle(
                            color: Colors.white60,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // 🎟 Ticket Quantity (Right Side)
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    'Ticket',
                    style: getmediumStyle(
                      color: Colors.white60,
                      fontSize: 11,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    attendee.ticketQuantity.toString(),
                    style: getboldStyle(
                      color: Colors.white,
                      fontSize: 15,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

