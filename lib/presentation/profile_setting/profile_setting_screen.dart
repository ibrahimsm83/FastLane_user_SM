// import 'dart:io';
//
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:image_picker/image_picker.dart';
// import '../../export_fastilne_user.dart';
//
// class EditProfileScreen extends StatefulWidget {
//   const EditProfileScreen({super.key});
//
//   @override
//   State<EditProfileScreen> createState() => _EditProfileScreenState();
// }
//
// class _EditProfileScreenState extends State<EditProfileScreen> {
//   File? _profileImage;
//   final ImagePicker _picker = ImagePicker();
//
//
//   bool isEditing = false;
//
//   final TextEditingController nameController = TextEditingController(
//     text: "Harrisonjack 235",
//   );
//   final TextEditingController emailController = TextEditingController(
//     text: "harrisonjack@email.com",
//   );
//   final TextEditingController phoneController = TextEditingController(
//     text: "012345674568",
//   );
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: ColorManager.kAppBlackColor,
//       appBar: AppBar(
//         backgroundColor: Colors.transparent,
//         elevation: 0,
//         leading: Padding(
//           padding: const EdgeInsets.all(8.0),
//           child: Container(
//             decoration: BoxDecoration(
//               color: ColorManager.kHintTextColor,
//               shape: BoxShape.circle,
//             ),
//             child: IconButton(
//               onPressed: () => Get.back(),
//               icon: Icon(Icons.arrow_back_ios_sharp, color: Colors.white),
//             ),
//           ),
//         ),
//         title: Text(
//           isEditing ? 'Edit Profile' : 'My Profile',
//           style: getboldStyle(color: ColorManager.kWhiteColor, fontSize: 18),
//         ),
//         centerTitle: true,
//         actions: [
//           Padding(
//             padding: const EdgeInsets.all(8.0),
//             child: Container(
//               decoration: BoxDecoration(
//                 color: ColorManager.primary,
//                 shape: BoxShape.circle,
//               ),
//               child: IconButton(
//                 iconSize: 20,
//                 icon: Icon(
//                   isEditing ? Icons.check : Icons.edit,
//                   color: Colors.white,
//                 ),
//                 onPressed: () {
//                   setState(() {
//                     isEditing = !isEditing;
//                   });
//                 },
//               ),
//             ),
//           ),
//         ],
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.symmetric(vertical: 16.0),
//         child: Column(
//           children: [
//             /// Profile Image with overlay
//             Stack(
//               alignment: Alignment.bottomRight,
//               children: [
//                 CircleAvatar(
//                     radius: 50,
//                     backgroundImage: _profileImage != null
//                         ? FileImage(_profileImage!)
//                         : const NetworkImage('https://i.pravatar.cc/300') as ImageProvider,
//                 // CircleAvatar(
//                 //   radius: 50,
//                 //   backgroundImage: NetworkImage('https://i.pravatar.cc/300'),
//                  ),
//                 if (isEditing)
//                   GestureDetector(
//                     onTap: _showImagePickerBottomSheet,
//                     child: CircleAvatar(
//                       radius: 16,
//                       backgroundColor: ColorManager.primary,
//                       child: const Icon(
//                         Icons.camera_alt,
//                         size: 16,
//                         color: Colors.black,
//                       ),
//                     ),
//                   ),
//                   // CircleAvatar(
//                   //   radius: 16,
//                   //   backgroundColor: ColorManager.primary,
//                   //   child: Icon(
//                   //     Icons.camera_alt,
//                   //     size: 16,
//                   //     color: Colors.black,
//                   //   ),
//                   // ),
//               ],
//             ),
//             const SizedBox(height: 12),
//             Text(
//               nameController.text,
//               style: getsemiboldStyle(
//                 color: ColorManager.kWhiteColor,
//                 fontSize: 18,
//               ),
//             ),
//             const SizedBox(height: 24),
//
//             /// Your custom form fields
//             CustomeTextFormField(
//               controller: nameController,
//               hintText: 'Name',
//               readOnly: !isEditing,
//               prefixIcon: Icon(Icons.person, color: ColorManager.primary),
//             ),
//             const SizedBox(height: 16),
//             CustomeTextFormField(
//               controller: emailController,
//               hintText: 'Email',
//               readOnly: !isEditing,
//               keyboardType: TextInputType.emailAddress,
//               prefixIcon: Icon(Icons.email, color: ColorManager.primary),
//             ),
//             const SizedBox(height: 16),
//             CustomeTextFormField(
//               controller: phoneController,
//               hintText: 'Phone',
//               readOnly: !isEditing,
//               keyboardType: TextInputType.phone,
//               prefixIcon: Icon(Icons.phone, color: ColorManager.primary),
//             ),
//
//             Align(
//               alignment: Alignment.topRight,
//               child: GestureDetector(
//                 onTap:
//                     () => Get.toNamed(
//                       AppRoutes.kChangeOrResetPasswordScreen,
//                       arguments: {'isChangePassword': true},
//                     ),
//                 child: Padding(
//                   padding: const EdgeInsets.only(
//                     top: 20,
//                     right: 22,
//                     bottom: 20,
//                   ),
//                   child: Text(
//                     AppStrings.kChangePassword,
//                     style: TextStyle(
//                       color: ColorManager.primary,
//                       fontFamily: FontConstants.fontFamily,
//                       fontWeight: FontWeightManager.semibold,
//                       decoration: TextDecoration.underline,
//                       decorationColor: ColorManager.primary,
//                       decorationStyle: TextDecorationStyle.solid,
//                       fontSize: AppSize.s15,
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//             const SizedBox(height: 32),
//
//             /// Update button
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 21),
//               child: CustomButton(
//                 text: AppStrings.kUpdate,
//                 onTap:
//                     isEditing
//                         ? () {
//                           showDialog(
//                             context: context,
//                             builder:
//                                 (_) => CustomConfirmationDialog(
//                                   icon: ImageAssets.kCheckIcon,
//                                   title: 'Profile Updated!',
//                                   message: 'Profile Updated successfully.',
//                                   primaryButtonText: 'Ok',
//                                   onPrimaryPressed: () {
//                                     Navigator.pop(context);
//                                     Get.offAllNamed(AppRoutes.kDashboardScreen);
//                                   },
//                                 ),
//                           );
//                         }
//                         : null,
//               ),
//             ),
//             const SizedBox(height: 15),
//             Container(
//               width: double.infinity,
//               padding: const EdgeInsets.symmetric(
//                 horizontal: 21,
//                 vertical: 10.0,
//               ),
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(30),
//               ),
//               child: ElevatedButton(
//                 onPressed: () {
//                   showDialog(
//                     context: context,
//                     builder:
//                         (_) => CustomConfirmationDialog(
//                           icon: ImageAssets.kDeleteIcon,
//                           title: 'Delete Account!',
//                           message:
//                               'Are you sure you want to delete your account?',
//                           primaryButtonText: 'Yes',
//                           secondaryButtonText: 'No',
//                           onSecondaryPressed: () => Navigator.pop(context),
//                           onPrimaryPressed: () {
//                             Navigator.pop(context);
//                             showDialog(
//                               context: context,
//                               builder:
//                                   (_) => CustomConfirmationDialog(
//                                     icon: ImageAssets.kDeleteIcon,
//                                     title: 'Account Deleted!',
//                                     message: 'Account deleted successfully.',
//                                     primaryButtonText: 'Ok',
//                                     onPrimaryPressed: () {
//                                       Navigator.pop(context);
//                                       Get.offAllNamed(AppRoutes.kLogin);
//                                     },
//                                   ),
//                             );
//                           },
//                         ),
//                   );
//                 },
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: Color(0xFFEF5356),
//                   // shadowColor: Colors.transparent,
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(30),
//                   ),
//                 ),
//                 child: Padding(
//                   padding: const EdgeInsets.symmetric(vertical: 15.0),
//                   child: const Text(
//                     'Delete Account',
//                     style: TextStyle(color: Colors.white),
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Future<void> _pickImage(ImageSource source) async {
//     final pickedFile = await _picker.pickImage(source: source);
//     if (pickedFile != null) {
//       setState(() {
//         _profileImage = File(pickedFile.path);
//       });
//     }
//   }
//
//   void _showImagePickerBottomSheet() {
//     showModalBottomSheet(
//       context: context,
//       backgroundColor: ColorManager.kAppBlackColor,
//       shape: const RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//       ),
//       builder: (_) {
//         return SafeArea(
//           child: Wrap(
//             children: [
//               ListTile(
//                 leading: const Icon(Icons.camera_alt, color: Colors.amber),
//                 title: const Text('Camera', style: TextStyle(color: Colors.white)),
//                 onTap: () {
//                   Navigator.pop(context);
//                   _pickImage(ImageSource.camera);
//                 },
//               ),
//               ListTile(
//                 leading: const Icon(Icons.photo_library, color: Colors.amber),
//                 title: const Text('Gallery', style: TextStyle(color: Colors.white)),
//                 onTap: () {
//                   Navigator.pop(context);
//                   _pickImage(ImageSource.gallery);
//                 },
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }
//
// }
