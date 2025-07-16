import 'package:fastline_user/presentation/create_event_screen/controller.dart';
import 'package:fastline_user/presentation/create_event_screen/tickets_tires_with_getx_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';

import '../../export_fastilne_user.dart';

class CreateEventScreen extends StatefulWidget {
  bool isEditEvent;
   CreateEventScreen({super.key})  : isEditEvent = Get.arguments?['isEditEvent'] ?? false;

  @override
  State<CreateEventScreen> createState() => _CreateEventScreenState();
}

class _CreateEventScreenState extends State<CreateEventScreen> {
  final TextEditingController eventNameController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController startTimeController = TextEditingController();
  final TextEditingController endTimeController = TextEditingController();
  final TextEditingController _dateController = TextEditingController();

  final controller = Get.put(CreateEventController());

  // Tags
  bool ladiesFree = false;
  bool studentFriendly = false;

  // Focus Nodes
  final FocusNode node = FocusNode();
  final FocusNode node1 = FocusNode();
  final FocusNode node2 = FocusNode();
  final FocusNode node3 = FocusNode();
  final FocusNode node4 = FocusNode();

  Future<void> selectTime(BuildContext context, bool isStartTime) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (picked != null) {
      final formattedTime = picked.format(context);
      setState(() {
        if (isStartTime) {
          startTimeController.text = formattedTime;
        } else {
          endTimeController.text = formattedTime;
        }
      });
    }
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );

    if (pickedDate != null) {
      setState(() {
        _dateController.text = DateFormat('dd/MM/yyyy').format(pickedDate);
      });
    }
  }

  void showPickerDialog(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (_) => SafeArea(
        child: Wrap(
          children: [
            ListTile(
              leading: Icon(Icons.camera_alt),
              title: Text("Camera"),
              onTap: () {
                controller.pickImage(ImageSource.camera);
                Get.back();
              },
            ),
            ListTile(
              leading: Icon(Icons.photo),
              title: Text("Gallery"),
              onTap: () {
                controller.pickImage(ImageSource.gallery);
                Get.back();
              },
            ),
          ],
        ),
      ),
    );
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
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 10),

            // Event Name
            CustomeTextFormField(
              hintText: "Event Name",
              prefixIcon: CustomPrefixIcon(iconPath: ImageAssets.kmyEventsBlack),
              focusNode: node,
              controller: eventNameController,
              validator: (val) => val == null || val.isEmpty ? "Enter Event Name" : null,
            ),
            const SizedBox(height: 25),

            // Select Date
            CustomeTextFormField(
              hintText: "Select Date",
              prefixIcon: CustomPrefixIcon(iconPath: ImageAssets.kSelectDate),
              focusNode: node1,
              controller: _dateController,
              onTap: () => _selectDate(context),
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
                      focusNode: node2,
                      onTap: () => selectTime(context, true),
                      controller: startTimeController,
                    ),
                  ),
                  const SizedBox(width: 10.0),
                  Expanded(
                    child: CustomeTextFormField(
                      horizontalMergin: 0.0,
                      hintText: "End Time",
                      prefixIcon: CustomPrefixIcon(iconPath: ImageAssets.kClock),
                      controller: endTimeController,
                      readOnly: true,
                      focusNode: node3,
                      onTap: () => selectTime(context, false),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Description
            CustomeTextFormField(
              hintText: "Write Description",
              focusNode: node4,
              controller: descriptionController,
              maxLines: 5,
              validator: (val) => val == null || val.isEmpty ? "Enter Description" : null,
            ),
            const SizedBox(height: 24),

            // Image Picker Grid
            Obx(() {
              final images = controller.selectedImages;
              final itemCount = images.length < 6 ? images.length + 1 : 6;
              return Container(
                height: 200,
                child: GridView.builder(
                  padding: const EdgeInsets.all(12),
                  itemCount: itemCount,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                  ),
                  itemBuilder: (context, index) {
                    if (index < images.length) {
                      return Stack(
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                image: FileImage(images[index]),
                                fit: BoxFit.cover,
                              ),
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          Positioned(
                            top: 4,
                            right: 4,
                            child: GestureDetector(
                              onTap: () => controller.removeImage(index),
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Colors.black54,
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(Icons.close, color: Colors.white, size: 20),
                              ),
                            ),
                          ),
                        ],
                      );
                    } else {
                      return GestureDetector(
                        onTap: () => showPickerDialog(context),
                        child: Container(
                          decoration: BoxDecoration(
                            color: ColorManager.kAppBlackColor,
                            border: Border.all(color: ColorManager.primaryDark),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SvgPicture.asset(ImageAssets.kUploadImageIcon),
                              const SizedBox(height: 10.0),
                              Text("Upload Image", style: getmediumStyle(color: ColorManager.kHintTextColor, fontSize: 12)),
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
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 21.0),
              child: Wrap(
                spacing: 12,
                children: [
                  _buildTagChip('Ladies Free', ladiesFree, (val) => setState(() => ladiesFree = val)),
                  _buildTagChip('Student Friendly', studentFriendly, (val) => setState(() => studentFriendly = val)),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Entry Type
            Row(
              children: [
                Expanded(
                  child: Obx(() => RadioListTile<bool>(
                    activeColor: ColorManager.primary,
                    title: Text("Paid Entry", style: getRegularStyle(color: ColorManager.kWhiteColor)),
                    value: false,
                    groupValue: controller.isFreeEntry.value,
                    onChanged: (val) => controller.toggleEntry(val!),
                  )),
                ),
                Expanded(
                  child: Obx(() => RadioListTile<bool>(
                    activeColor: ColorManager.primary,
                    title: Text("Free Entry", style: getRegularStyle(color: ColorManager.kWhiteColor)),
                    value: true,
                    groupValue: controller.isFreeEntry.value,
                    onChanged: (val) => controller.toggleEntry(val!),
                  )),
                ),
              ],
            ),

            const SizedBox(height: 24),

            // Ticket Tiers
            Obx(() => controller.isFreeEntry.value ? const SizedBox.shrink() : TicketTiersGetXWidget()),

            const SizedBox(height: 24),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 21),
              child: CustomButton(
                text: widget.isEditEvent?'Update' :"Save & Publish",
                onTap: () {
                  if(widget.isEditEvent){
                    showDialog(
                      context: context,
                      builder: (_) => CustomConfirmationDialog(
                        icon: ImageAssets.kCheckIcon,
                        title: 'Successfully!',
                        message: 'Event has been updated successfully.',
                        primaryButtonText: 'Ok',
                        onPrimaryPressed: () {
                          Navigator.pop(context);
                          Get.back();
                        },
                      ),
                    );
                  }else{
                    showDialog(
                      context: context,
                      builder: (_) => CustomConfirmationDialog(
                        icon: ImageAssets.kCheckIcon,
                        title: 'Successfully!',
                        message: 'Event has been created successfully.',
                        primaryButtonText: 'Ok',
                        onPrimaryPressed: () {
                          Navigator.pop(context);
                          Get.back();
                        },
                      ),
                    );
                  }

                },
              ),
            ),
            const SizedBox(height: 50),
          ],
        ),
      ),
    );
  }

  Widget _buildTagChip(String label, bool value, ValueChanged<bool> onChanged) {
    return FilterChip(
      label: Text(label),
      selected: value,
      onSelected: onChanged,
      selectedColor: ColorManager.primary,
      checkmarkColor: Colors.white,
      backgroundColor: const Color(0xFF1B1E14),
      labelStyle: const TextStyle(color: Colors.white),
    );
  }

  TextStyle _labelStyle() => const TextStyle(
    color: Colors.white,
    fontSize: 16,
    fontWeight: FontWeight.w600,
  );
}
