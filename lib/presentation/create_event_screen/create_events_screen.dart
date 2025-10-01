import 'dart:io';

import 'package:fastline_user/presentation/create_event_screen/tickets_tires_with_getx_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';

import '../../controller/create_event_controller.dart';
import '../../export_fastilne_user.dart';

class CreateEventScreen extends StatefulWidget {
  bool isEditEvent;
   CreateEventScreen({super.key})  : isEditEvent = Get.arguments?['isEditEvent'] ?? false;

  @override
  State<CreateEventScreen> createState() => _CreateEventScreenState();
}

class _CreateEventScreenState extends State<CreateEventScreen> {
  // final TextEditingController eventNameController = TextEditingController();
  // final TextEditingController descriptionController = TextEditingController();
  // final TextEditingController startTimeController = TextEditingController();
  // final TextEditingController endTimeController = TextEditingController();
  // final TextEditingController _dateController = TextEditingController();

  final controller = Get.put(CreateEventController());

  // Tags
  bool ladiesFree = false;
  bool studentFriendly = false;

  // Focus Nodes
  // final FocusNode node = FocusNode();
  // final FocusNode node1 = FocusNode();
  // final FocusNode node2 = FocusNode();
  // final FocusNode node3 = FocusNode();
  // final FocusNode node4 = FocusNode();

  // Future<void> selectTime(BuildContext context, bool isStartTime) async {
  //   final TimeOfDay? picked = await showTimePicker(
  //     context: context,
  //     initialTime: TimeOfDay.now(),
  //   );
  //   if (picked != null) {
  //     final formattedTime = picked.format(context);
  //     setState(() {
  //       if (isStartTime) {
  //         startTimeController.text = formattedTime;
  //       } else {
  //         endTimeController.text = formattedTime;
  //       }
  //     });
  //   }
  // }
  //
  // Future<void> _selectDate(BuildContext context) async {
  //   final DateTime? pickedDate = await showDatePicker(
  //     context: context,
  //     initialDate: DateTime.now(),
  //     firstDate: DateTime(2000),
  //     lastDate: DateTime(2100),
  //   );
  //
  //   if (pickedDate != null) {
  //     setState(() {
  //       _dateController.text = DateFormat('dd/MM/yyyy').format(pickedDate);
  //     });
  //   }
  // }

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
              onPressed: () => Get.back(),
              icon: Icon(Icons.arrow_back_ios_sharp, color: Colors.white),
            ),
          ),
        ),
        title:  Text(
         widget.isEditEvent?'Edit Event': 'Create Event',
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
                prefixIcon: CustomPrefixIcon(iconPath: ImageAssets.kmyEventsBlack),
                focusNode: controller.node,
                controller: controller.eventNameController,
                validator: (val) => val == null || val.isEmpty ? "Enter Event Name" : null,
              ),
              const SizedBox(height: 25),

              // Select Date
              CustomeTextFormField(
                hintText: "Select Date",
                prefixIcon: CustomPrefixIcon(iconPath: ImageAssets.kSelectDate),
                focusNode: controller.node1,
                controller: controller.dateController,
                onTap: () => controller.selectDate(context),
                validator: (val) =>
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
                        prefixIcon: CustomPrefixIcon(iconPath: ImageAssets.kClock),
                        readOnly: true,
                        controller: controller.startTimeController,
                        focusNode: controller.node2,
                        onTap: () => controller.selectTime(context, true),
                        validator: (val) =>
                        val == null || val.isEmpty ? "Select Start Time" : null,
                      ),
                    ),
                    const SizedBox(width: 10.0),
                    Expanded(
                      child: CustomeTextFormField(
                        horizontalMergin: 0.0,
                        hintText: "End Time",
                        prefixIcon: CustomPrefixIcon(iconPath: ImageAssets.kClock),
                        controller: controller.endTimeController,
                        focusNode: controller.node3,
                        readOnly: true,
                        onTap: () => controller.selectTime(context, false),
                        validator: (val) =>
                        val == null || val.isEmpty ? "Select End Time" : null,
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
                validator: (val) => val == null || val.isEmpty ? "Enter Description" : null,
              ),
              const SizedBox(height: 24),
              Obx(() {
                return SizedBox(
                  height: 160,
                  child: GridView.builder(
                    physics:
                    const NeverScrollableScrollPhysics(),
                    padding: const EdgeInsets.all(12),
                    itemCount:
                    controller.imagesList.length < 3
                        ? controller.imagesList.length + 1
                        : 3,
                    gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      mainAxisSpacing: 12,
                      crossAxisSpacing: 12,
                    ),
                    itemBuilder: (context, index) {
                      if (index <
                          controller.imagesList.length) {
                        return Stack(
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                image: DecorationImage(
                                  image: FileImage(
                                    File(
                                      controller
                                          .imagesList[index]
                                          .path,
                                    ),
                                  ),
                                  fit: BoxFit.cover,
                                ),
                                borderRadius:
                                BorderRadius.circular(8),
                              ),
                            ),
                            Positioned(
                              top: 4,
                              right: 4,
                              child: GestureDetector(
                                onTap:
                                    () => controller
                                    .removeImage(index),
                                child: Container(
                                  decoration:
                                  const BoxDecoration(
                                    color: Colors.black54,
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(
                                    Icons.close,
                                    color: Colors.white,
                                    size: 20,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        );
                      } else {
                        return

                          GestureDetector(
                            onTap: () {
                              Utils.showImageSourceSheet(
                                context: context,
                                setFile:
                                controller
                                    .setCameraDocumentFile,
                              );
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                color:
                                ColorManager.kAppBlackColor,
                                border: Border.all(
                                  color: ColorManager.primaryDark,
                                ),
                                borderRadius:
                                BorderRadius.circular(8),
                              ),
                              child: Column(
                                mainAxisAlignment:
                                MainAxisAlignment.center,
                                children: [
                                  SvgPicture.asset(
                                    ImageAssets.kUploadImageIcon,
                                  ),
                                  const SizedBox(height: 10.0),
                                  Text(
                                    "Upload Image",
                                    style: getmediumStyle(
                                      color:
                                      ColorManager
                                          .kHintTextColor,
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
              // Tags
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 21.0),
                child: Text('Tags', style: _labelStyle()),
              ),
              const SizedBox(height: 12),
              // Tags
              Row(
                children: [
                  Obx(() => FilterChip(
                    label: const Text("Ladies Free"),
                    selected: controller.ladiesFree.value,
                    onSelected: (v) => controller.ladiesFree.value = v,
                    selectedColor: ColorManager.primary,
                  )),
                  const SizedBox(width: 12),
                  Obx(() => FilterChip(
                    label: const Text("Student Friendly"),
                    selected: controller.studentFriendly.value,
                    onSelected: (v) => controller.studentFriendly.value = v,
                    selectedColor: ColorManager.primary,
                  )),
                ],
              ),
              // Padding(
              //   padding: const EdgeInsets.symmetric(horizontal: 21.0),
              //   child: Wrap(
              //     spacing: 12,
              //     children: [
              //       _buildTagChip('Ladies Free', ladiesFree, (val) => setState(() => ladiesFree = val)),
              //       _buildTagChip('Student Friendly', studentFriendly, (val) => setState(() => studentFriendly = val)),
              //     ],
              //   ),
              // ),

              // const SizedBox(height: 16),

              // Entry Type
              const SizedBox(height: 24),

              // Entry Type
              Obx(() => Column(
                children: [
                  RadioListTile<bool>(
                    title: const Text("Paid Entry", style: TextStyle(color: Colors.white)),
                    value: false,
                    groupValue: controller.isFreeEntry.value,
                    onChanged: (v) => controller.toggleEntry(v!),
                  ),
                  RadioListTile<bool>(
                    title: const Text("Free Entry", style: TextStyle(color: Colors.white)),
                    value: true,
                    groupValue: controller.isFreeEntry.value,
                    onChanged: (v) => controller.toggleEntry(v!),
                  ),
                ],
              )),
              const SizedBox(height: 24),

              // Row(
              //   children: [
              //     Expanded(
              //       child: Obx(() => RadioListTile<bool>(
              //         activeColor: ColorManager.primary,
              //         title: Text("Paid Entry", style: getRegularStyle(color: ColorManager.kWhiteColor)),
              //         value: false,
              //         groupValue: controller.isFreeEntry.value,
              //         onChanged: (val) => controller.toggleEntry(val!),
              //       )),
              //     ),
              //     Expanded(
              //       child: Obx(() => RadioListTile<bool>(
              //         activeColor: ColorManager.primary,
              //         title: Text("Free Entry", style: getRegularStyle(color: ColorManager.kWhiteColor)),
              //         value: true,
              //         groupValue: controller.isFreeEntry.value,
              //         onChanged: (val) => controller.toggleEntry(val!),
              //       )),
              //     ),
              //   ],
              // ),

              const SizedBox(height: 24),
              // Ticket Tiers
              Obx(() => controller.isFreeEntry.value ? const SizedBox.shrink() : TicketTiersGetXWidget()),
              const SizedBox(height: 24),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 21),
                child: CustomButton(
                  text: widget.isEditEvent?'Update' :"Save & Publish",
                  onTap: () => controller.saveEvent(isEditEvent: widget.isEditEvent),
                  // onTap: () {
                    // if(widget.isEditEvent){
                    //   showDialog(
                    //     context: context,
                    //     builder: (_) => CustomConfirmationDialog(
                    //       icon: ImageAssets.kCheckIcon,
                    //       title: 'Successfully!',
                    //       message: 'Event has been updated successfully.',
                    //       primaryButtonText: 'Ok',
                    //       onPrimaryPressed: () {
                    //         Navigator.pop(context);
                    //         Get.back();
                    //       },
                    //     ),
                    //   );
                    // }else{
                    //   showDialog(
                    //     context: context,
                    //     builder: (_) => CustomConfirmationDialog(
                    //       icon: ImageAssets.kCheckIcon,
                    //       title: 'Successfully!',
                    //       message: 'Event has been created successfully.',
                    //       primaryButtonText: 'Ok',
                    //       onPrimaryPressed: () {
                    //         Navigator.pop(context);
                    //         Get.back();
                    //       },
                    //     ),
                    //   );
                    // }

                  // },
                ),
              ),
              const SizedBox(height: 50),
            ],
          ),
        ),
      ),
    );
  }

  // Widget _buildTagChip(String label, bool value, ValueChanged<bool> onChanged) {
  //   return FilterChip(
  //     label: Text(label),
  //     selected: value,
  //     onSelected: onChanged,
  //     selectedColor: ColorManager.primary,
  //     checkmarkColor: Colors.white,
  //     backgroundColor: const Color(0xFF1B1E14),
  //     labelStyle: const TextStyle(color: Colors.white),
  //   );
  // }

  TextStyle _labelStyle() => const TextStyle(
    color: Colors.white,
    fontSize: 16,
    fontWeight: FontWeight.w600,
  );
}
