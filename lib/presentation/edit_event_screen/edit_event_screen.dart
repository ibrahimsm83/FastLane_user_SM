import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import '../../controller/edit_event_controller.dart';
import '../../export_fastilne_user.dart';
import '../create_event_screen/tickets_tires_with_getx_widget.dart';

class EditEventScreen extends StatelessWidget {
  EditEventScreen({super.key});

  final controller = Get.put(EditEventController());

  // Tags
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus(); // hide keyboard
      },
      child: Scaffold(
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
                onPressed: () => Get.back(),
                icon: Icon(Icons.arrow_back_ios_sharp, color: Colors.white),
              ),
            ),
          ),
          title: Text(
            'Edit Event',
            style: getboldStyle(color: ColorManager.kWhiteColor, fontSize: 18),
          ),
          centerTitle: true,
        ),
        body: Form(
          key: controller.formKey,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 10),

                // Event Name
                CustomeTextFormField(
                  hintText: "Event Name",
                  prefixIcon: CustomPrefixIcon(
                    iconPath: ImageAssets.kmyEventsBlack,
                  ),
                  focusNode: controller.node0,
                  controller: controller.eventNameController,
                  validator:
                      (val) =>
                          val == null || val.isEmpty
                              ? "Enter Event Name"
                              : null,
                ),
                const SizedBox(height: 25),

                // Select Date
                CustomeTextFormField(
                  hintText: "Select Date",
                  prefixIcon: CustomPrefixIcon(
                    iconPath: ImageAssets.kSelectDate,
                  ),
                  focusNode: controller.node1,
                  controller: controller.dateController,
                  onTap: () => controller.selectDate(context),
                  validator:
                      (val) =>
                          val == null || val.isEmpty ? "Select Date" : null,
                ),
                const SizedBox(height: 16),

                // Start & End Time
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Row(
                    children: [
                      Expanded(
                        child: CustomeTextFormField(
                          horizontalMergin: 0.0,
                          hintText: "Start Time",
                          prefixIcon: CustomPrefixIcon(
                            iconPath: ImageAssets.kClock,
                          ),
                          readOnly: true,
                          controller: controller.startTimeController,
                          focusNode: controller.node2,
                          onTap: () => controller.selectTime(context, true),
                          validator:
                              (val) =>
                                  val == null || val.isEmpty
                                      ? "Select Start Time"
                                      : null,
                        ),
                      ),
                      const SizedBox(width: 10.0),
                      Expanded(
                        child: CustomeTextFormField(
                          horizontalMergin: 0.0,
                          hintText: "End Time",
                          prefixIcon: CustomPrefixIcon(
                            iconPath: ImageAssets.kClock,
                          ),
                          controller: controller.endTimeController,
                          focusNode: controller.node3,
                          readOnly: true,
                          onTap: () => controller.selectTime(context, false),
                          validator:
                              (val) =>
                                  val == null || val.isEmpty
                                      ? "Select End Time"
                                      : null,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                // Description
                CustomeTextFormField(
                  hintText: "Write Description",
                  controller: controller.descriptionController,
                  focusNode: controller.node4,
                  maxLines: 5,
                  validator:
                      (val) =>
                          val == null || val.isEmpty
                              ? "Enter Description"
                              : null,
                ),
                const SizedBox(height: 12),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Event Images",
                        style: getmediumStyle(
                          color: ColorManager.kWhiteColor,
                          fontSize: 16,
                        ),
                      ),
                      IconButton(
                        icon: Icon(
                          Icons.delete,
                          size: 20,
                          color: ColorManager.kWhiteColor,
                        ),
                        onPressed: controller.toggleEditMode,
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 05),
                Obx(() {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: GridView.builder(
                      itemCount:
                          controller.networkImageUrls.length +
                          controller.selectedImages.length +
                          ((controller.networkImageUrls.length +
                                      controller.selectedImages.length) <
                                  3
                              ? 1
                              : 0),
                      // controller.networkImageUrls.length + (controller.networkImageUrls.length < 6 ? 1 : 0),
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      padding: EdgeInsets.symmetric(horizontal: 8),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        mainAxisSpacing: 8,
                        crossAxisSpacing: 8,
                        childAspectRatio: 1,
                      ),
                      itemBuilder: (context, index) {
                        final totalNetwork = controller.networkImageUrls.length;
                        if (index < totalNetwork) {
                          return Obx(
                            () => Stack(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(10),
                                  child: CachedNetworkImage(
                                    imageUrl:
                                        controller.networkImageUrls[index],
                                    fit: BoxFit.cover,
                                    width: double.infinity,
                                    height: double.infinity,
                                    placeholder:
                                        (context, url) => Center(
                                          child: CircularProgressIndicator(
                                            strokeWidth: 2,
                                          ),
                                        ),
                                    errorWidget:
                                        (context, url, error) => Icon(
                                          Icons.error,
                                          color: Colors.red,
                                        ),
                                  ),
                                ),
                                if (controller.isEditMode.value)
                                  Positioned(
                                    top: 4,
                                    right: 4,
                                    child: GestureDetector(
                                      onTap:
                                          () => controller.deleteImage(index),
                                      child: CircleAvatar(
                                        radius: 12,
                                        backgroundColor: ColorManager.primary,
                                        child: Icon(
                                          Icons.close,
                                          size: 16,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          );
                        }
                        // ✅ Case 2: Local picked images
                        else if (index <
                            totalNetwork + controller.selectedImages.length) {
                          final fileIndex = index - totalNetwork;
                          final fileImage =
                              controller.selectedImages[fileIndex];
                          return Obx(
                            () => Stack(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(10),
                                  child: Image.file(
                                    fileImage,
                                    fit: BoxFit.cover,
                                    width: double.infinity,
                                    height: double.infinity,
                                  ),
                                ),
                                if (controller.isEditMode.value)
                                  Positioned(
                                    top: 4,
                                    right: 4,
                                    child: GestureDetector(
                                      onTap:
                                          () =>
                                              controller.removeImage(fileIndex),
                                      child: CircleAvatar(
                                        radius: 12,
                                        backgroundColor: ColorManager.primary,
                                        child: Icon(
                                          Icons.close,
                                          size: 16,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          );
                        } else {
                          return GestureDetector(
                            onTap: () {
                              Utils.showImageSourceSheet(
                                context: context,
                                setFile: controller.addNewImage,
                              );
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                color: ColorManager.kAppBlackColor,
                                border: Border.all(
                                  color: ColorManager.primaryDark,
                                ),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  SvgPicture.asset(
                                    ImageAssets.kUploadImageIcon,
                                  ),
                                  const SizedBox(height: 10.0),
                                  Text(
                                    "Upload Image",
                                    style: getmediumStyle(
                                      color: ColorManager.kHintTextColor,
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }
                      },
                    ),
                  );
                }),

                // TicketTiersGetXWidget(),
                const SizedBox(height: 50),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 21),
                  child: CustomButton(
                    text: 'Update',
                    onTap: () {
                      if (controller.formKey.currentState!.validate()) {
                        controller.updateEvent(context);
                      }
                    },
                  ),
                ),
                const SizedBox(height: 50),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Text(
                    "Ticket Tiers Edit",
                    style: getboldStyle(color: Colors.white, fontSize: 16),
                  ),
                ),
                SizedBox(height: 12),
                Obx(() {

                  return Column(
                    children: List.generate(
                      controller.tickets.length,
                          (index) {
print(controller.tickets.first.ticketId);
                        final ticket = controller.tickets[index];

                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),

                          child: Container(
                            padding: EdgeInsets.all(12),

                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(color: ColorManager.primaryDark),
                            ),

                            child: Column(
                              children: [

                               Text(ticket.tierController.text,style: getboldStyle(color: ColorManager.primary),),
                                // CustomeTextFormField(
                                //   controller: ticket.tierController,
                                //   hintText: "Ticket Tier",
                                // ),

                                SizedBox(height: 10),

                                CustomeTextFormField(
                                  hintText: "Set Pricing",
                                  keyboardType:TextInputType.number,
                                  prefixIcon: CustomPrefixIcon(iconPath: ImageAssets.kPricing,),
                                  controller:  ticket.priceController,
                                ),

                                SizedBox(height: 10),
                                CustomeTextFormField(
                                  hintText: "Ticket Limits",
                                  keyboardType:TextInputType.number,
                                  prefixIcon: CustomPrefixIcon(iconPath: ImageAssets.kTicketsLimit),
                                  controller:  ticket.limitController,
                                ),

                                SizedBox(height: 10),
                                CustomeTextFormField(
                                  hintText: "Perks (comma separated)",
                                  prefixIcon: CustomPrefixIcon(iconPath: ImageAssets.kPerks),
                                   controller: ticket.perksController,
                                ),

                                SizedBox(height: 12),

                                Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 30.0),
                                  child: CustomButton(

                                    text: "Update Ticket",
                                    onTap: () {
                                      controller.updateSingleTicket(index);
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  );
                }),
                SizedBox(height: 60),
              ],
            ),
          ),
        ),
      ),
    );
  }

  TextStyle _labelStyle() => const TextStyle(
    color: Colors.white,
    fontSize: 16,
    fontWeight: FontWeight.w600,
  );
}
