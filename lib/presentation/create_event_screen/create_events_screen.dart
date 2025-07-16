import 'package:fastline_user/presentation/create_event_screen/controller.dart';
import 'package:fastline_user/presentation/create_event_screen/tickets_tires_with_getx_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../../export_fastilne_user.dart';

class CreateEventScreen extends StatefulWidget {
  const CreateEventScreen({super.key});

  @override
  State<CreateEventScreen> createState() => _CreateEventScreenState();
}

class _CreateEventScreenState extends State<CreateEventScreen> {
  final TextEditingController eventNameController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();

  TextEditingController timeController = TextEditingController();

  Future<void> selectTime(BuildContext context) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (picked != null) {
      timeController.text = picked.format(context);
    }
  }

  FocusNode node = FocusNode();

  // Dummy selected images
  List<String> selectedImages = [
    'https://via.placeholder.com/150',
    'https://via.placeholder.com/150',
  ];

  // Tags
  bool ladiesFree = false;
  bool studentFriendly = false;
  String entryType = 'Paid';

  // Dummy Ticket Tiers
  final List<String> ticketTiers = ['General', 'VIP', 'Early Bird', 'Parts'];
  final controller = Get.put(CreateEventController());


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
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Create Event',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Event Name
            SizedBox(height: 10),
            CustomeTextFormField(
              hintText: "Event Name",
              prefixIcon: CustomPrefixIcon(
                iconPath: ImageAssets.kmyEventsBlack,
              ),
              focusNode: node,
              controller: eventNameController,
              validator: (String? val) {
                if (val == null || val.isEmpty) {
                  return "Enter Event Name";
                }
                return null;
              },
            ),
            SizedBox(height: 25),
            CustomeTextFormField(
              hintText: "Select Date",
              prefixIcon: CustomPrefixIcon(iconPath: ImageAssets.kUser),
              focusNode: node,
              controller: eventNameController,
              validator: (String? val) {
                if (val == null || val.isEmpty) {
                  return "Enter Select Date";
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Row(
                children: [
                  Expanded(
                    child: CustomeTextFormField(
                      horizontalMergin: 0.0,
                      hintText: "Start Time",
                      prefixIcon: CustomPrefixIcon(iconPath: ImageAssets.kUser),
                      readOnly: true,
                      controller: eventNameController,
                      // validator: (String? val) {
                      //   if (val == null || val.isEmpty) {
                      //     return "Enter Select Date";
                      //   }
                      //   return null;
                      // },
                    ),
                  ),
                  SizedBox(width: 10.0),
                  ///EndTime
                  Expanded(
                    child: CustomeTextFormField(
                      horizontalMergin: 0.0,
                      hintText: "End Time",
                      prefixIcon: CustomPrefixIcon(iconPath: ImageAssets.kUser),
                      controller: eventNameController,
                      readOnly: true,
                      // validator: (String? val) {
                      //   if (val == null || val.isEmpty) {
                      //     return "Enter Select Date";
                      //   }
                      //   return null;
                      // },
                    ),
                  ),
                  // Expanded(child: _buildDropdownField('Start Time')),
                  // const SizedBox(width: 12),
                  // Expanded(child: _buildDropdownField('End Time')),
                ],
              ),
            ),

            const SizedBox(height: 16),
            CustomeTextFormField(
              hintText: "Write Description",
              // prefixIcon: CustomPrefixIcon(
              //   iconPath: ImageAssets.kmyEventsBlack,
              // ),
              focusNode: node,
              controller: eventNameController,
              maxLines: 5,
              validator: (String? val) {
                if (val == null || val.isEmpty) {
                  return "Enter Description";
                }
                return null;
              },
            ),

            const SizedBox(height: 24),

            Obx(() {
              final images = controller.selectedImages;
              final itemCount = images.length < 6 ? images.length + 1 : 6;
              return Container(
                height: 200,
                child: GridView.builder(
                  padding: EdgeInsets.all(12),
                  itemCount: itemCount,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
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
                                child: Icon(Icons.close,
                                    color: Colors.white, size: 20),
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
                            color:ColorManager.kAppBlackColor,
                            border: Border.all(color: ColorManager.primaryDark),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SvgPicture.asset(ImageAssets.kUploadImageIcon),
                              SizedBox(height: 10.0),
                              Text("Upload Image",style: getmediumStyle(color: ColorManager.kHintTextColor,fontSize: 12),),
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
              padding: EdgeInsets.symmetric(horizontal: 21.0),
              child: Wrap(
                spacing: 12,
                children: [
                  _buildTagChip('Ladies Free', ladiesFree, (val) {
                    setState(() => ladiesFree = val);
                  }),
                  _buildTagChip('Student Friendly', studentFriendly, (val) {
                    setState(() => studentFriendly = val);
                  }),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: Obx(
                    () => RadioListTile<bool>(
                      title: Text("Paid Entry",style: getRegularStyle(color: ColorManager.kWhiteColor),),
                      value: false,
                      groupValue: controller.isFreeEntry.value,
                      onChanged: (val) => controller.toggleEntry(val!),
                    ),
                  ),
                ),
                Expanded(
                  child: Obx(
                    () => RadioListTile<bool>(
                      title: Text("Free Entry",style: getRegularStyle(color: ColorManager.kWhiteColor),),
                      value: true,
                      groupValue: controller.isFreeEntry.value,
                      onChanged: (val) => controller.toggleEntry(val!),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            // Ticket Tier Section
            Obx(
              () =>
                  controller.isFreeEntry.value
                      ? const SizedBox.shrink() // Hide
                      : TicketTiersGetXWidget(),

            ),
            const SizedBox(height: 24),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 21),
              child: CustomButton(
                text: AppStrings.kSignup,
                onTap: () {

                    Get.back();
                    // print(_emailController.text);
                    // print(_passwordController.text);
                    // Get.offAllNamed(AppRoutes.kHomeScreen);
                    // CustomSnacksBar.showSnackBar(
                    //   context,
                    //   "SignUp Successfully",
                    //   icon: Icon(
                    //     Icons.check,
                    //     color: ColorManager.kWhiteColor,
                    //   ),
                    // );

                },
              ),
            ),
            // _buildSaveButton(),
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
      selectedColor: const Color(0xFF9E8410),
      checkmarkColor: Colors.black,
      backgroundColor: const Color(0xFF1B1E14),
      labelStyle: const TextStyle(color: Colors.white),
    );
  }

  Widget _buildRadioOption(String label, String value) {
    return Expanded(
      child: RadioListTile<String>(
        value: value,
        groupValue: entryType,
        onChanged: (val) {
          setState(() => entryType = val ?? 'Paid');
        },
        title: Text(label, style: const TextStyle(color: Colors.white)),
        activeColor: const Color(0xFF9E8410),
        dense: true,
        contentPadding: EdgeInsets.zero,
      ),
    );
  }

  Widget _buildTierRow(String tier) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFF1B1E14),
        borderRadius: BorderRadius.circular(8),
      ),
      child: ListTile(
        title: Text(tier, style: const TextStyle(color: Colors.white)),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextButton(
              onPressed: () {},
              child: const Text(
                'Set Pricing',
                style: TextStyle(color: Color(0xFF9E8410)),
              ),
            ),
            TextButton(
              onPressed: () {},
              child: const Text(
                'Ticket Limits',
                style: TextStyle(color: Color(0xFF9E8410)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSaveButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {},
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 16),
          backgroundColor: const Color(0xFF9E8410),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        child: const Text(
          'Save & Publish',
          style: TextStyle(color: Colors.black),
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





class TicketTiersWidget extends StatelessWidget {
  const TicketTiersWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // For selection state (replace with GetX if needed)
    final ValueNotifier<List<String>> selectedTiers = ValueNotifier(['General']);

    Widget buildTier(String title) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ValueListenableBuilder<List<String>>(
            valueListenable: selectedTiers,
            builder: (_, selected, __) {
              return CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                dense: true,
                activeColor: Colors.yellow,
                checkColor: Colors.black,
                title: Text(
                  title,
                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
                ),
                value: selected.contains(title),
                onChanged: (val) {
                  if (val == true) {
                    selectedTiers.value = [...selected, title];
                  } else {
                    selectedTiers.value = selected.where((e) => e != title).toList();
                  }
                },
                controlAffinity: ListTileControlAffinity.leading,
              );
            },
          ),
          Row(
            children: [
              Expanded(
                child: Container(
                  margin: EdgeInsets.only(right: 8),
                  padding: EdgeInsets.symmetric(vertical: 14),
                  decoration: BoxDecoration(
                    color: Color(0xFF1E1E1E),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.attach_money, color: Colors.amber),
                      SizedBox(width: 6),
                      Text(
                        'Set Pricing',
                        style: TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: Container(
                  margin: EdgeInsets.only(left: 8),
                  padding: EdgeInsets.symmetric(vertical: 14),
                  decoration: BoxDecoration(
                    color: Color(0xFF1E1E1E),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.confirmation_num, color: Colors.amber),
                      SizedBox(width: 6),
                      Text(
                        'Ticket Limits',
                        style: TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 12),
        ],
      );
    }

    return Container(
      padding: EdgeInsets.all(16),
      color: Colors.black,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Ticket Tiers",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
          ),
          SizedBox(height: 12),
          buildTier("General"),
          buildTier("VIP"),
          buildTier("Early Bird"),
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
