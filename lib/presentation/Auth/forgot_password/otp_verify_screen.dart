import 'dart:async';
import 'package:circular_countdown_timer/circular_countdown_timer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import '../../../controller/forgot_password_controller.dart';
import '../../../export_fastilne_user.dart';

class OtpVerifyScreen extends StatefulWidget {
  const OtpVerifyScreen({super.key});

  @override
  State<OtpVerifyScreen> createState() => _OtpVerifyScreenState();
}

class _OtpVerifyScreenState extends State<OtpVerifyScreen> {
  TextEditingController textEditingController = TextEditingController();
  final ForgotPasswordController _forgotPasswordController =
  Get.put(ForgotPasswordController());

  StreamController<ErrorAnimationType>? errorController;

  // 👇 Timer controller
  final CountDownController _timerController = CountDownController();
  bool isResendAvailable = true;
  bool isTimerRunning = true; // initState me hi timer start hoga

  bool hasError = false;
  String currentText = "";
  final formKey = GlobalKey<FormState>();

  @override
  void initState() {
    errorController = StreamController<ErrorAnimationType>();
    super.initState();
    // InitState par hi timer start
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _timerController.start();
    });
  }

  @override
  void dispose() {
    errorController!.close();

    super.dispose();
  }

  // snackBar Widget
  snackBar(String? message) {
    return ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          message!,
          style: TextStyle(color: ColorManager.kBlackColor),
        ),
        backgroundColor: ColorManager.secondary,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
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
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            AppLogoView(),
            SizedBox(height: 40),
            CustomTitleDesWidget(
              title: AppStrings.kOTP,
              description: AppStrings.kPleaseCheckYourEmail,
            ),
            SizedBox(height: 45),
            Form(
              key: formKey,
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: AppSize.sizeWidth(context) * 0.05,
                ),
                child: PinCodeTextField(
                  appContext: context,
                  length: 6,
                  enabled: isTimerRunning, // ✅ enable only when timer running
                  obscureText: false,
                  animationType: AnimationType.fade,
                  keyboardType: TextInputType.number,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  pinTheme: PinTheme(
                    inactiveColor: ColorManager.kGreyColor,
                    inactiveFillColor: ColorManager.kTextFieldFillColor,
                    selectedFillColor: ColorManager.kTextFieldFillColor,
                    shape: PinCodeFieldShape.box,
                    activeColor: ColorManager.primary,
                    errorBorderColor: ColorManager.kRedColor,
                    borderRadius: BorderRadius.circular(10),
                    // fieldHeight: 50,
                    fieldWidth: 50,
                    activeFillColor: ColorManager.kTextFieldFillColor,
                  ),
                  animationDuration: Duration(milliseconds: 300),
                  textStyle: TextStyle(color: ColorManager.kWhiteColor),
                  enableActiveFill: true,
                  errorAnimationController: errorController,
                  controller: textEditingController,
                  onCompleted: (v) {
                    print("Completed");
                  },
                  onChanged: (value) {
                    print(value);
                    setState(() {
                      currentText = value;
                    });
                  },
                  beforeTextPaste: (text) {
                    print("Allowing to paste $text");
                    //if you return true then it will show the paste confirmation dialog. Otherwise if false, then nothing will happen.
                    //but you can show anything you want here, like your pop up saying wrong paste format or etc
                    return true;
                  },
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30.0),
              child: Text(
                hasError ? "*Please fill up all the cells properly" : "",
                style: const TextStyle(
                  color: Colors.red,
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),




            SizedBox(height: 40),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 21),
              child: CustomButton(
                text: AppStrings.kContinue,
                onTap:isTimerRunning
                    ? () {
                  formKey.currentState!.validate();
                  if (currentText.length != 6) {
                    // snackBar("OTP is 1234");
                    errorController!.add(ErrorAnimationType
                        .shake); // Triggering error shake animation
                    setState(() => hasError = true);
                  } else {
                    setState(
                          () {
                        hasError = false;
                      },
                    );
                    _forgotPasswordController.verifyOTP(
                        otpCode: int.parse(textEditingController.text.trim()));

                    // Get.toNamed(AppRoutes.kResetPasswordScreen,
                    //   arguments: {'isChangePassword': false},
                    // );
                  }
                  // if (currentText.length != 6 || currentText != "000000") {
                  //   snackBar("OTP is 000000");
                  //   errorController!.add(ErrorAnimationType.shake);
                  //   setState(() => hasError = true);
                  // } else {
                  //   setState(() => hasError = false);
                  //   snackBar("OTP Verified!!");
                  //
                  //   // Get.toNamed(
                  //   //   AppRoutes.kChangeOrResetPasswordScreen,
                  //   //   arguments: {'isChangePassword': false},
                  //   // );
                  // }
                }
                : null, // ✅ disable when timer complete
              ),
            ),
            const SizedBox(height: 50),
            // 👇 Timer + Resend
            CircularCountDownTimer(
              duration: 60, // 60 sec timer
              initialDuration: 0,
              controller: _timerController,
              width: 80,
              height: 80,
              ringColor: Colors.grey[300]!,
              fillColor: ColorManager.primary,
              strokeWidth: 6.0,
              strokeCap: StrokeCap.round,
              textStyle: const TextStyle(
                fontSize: 18.0,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
              textFormat: CountdownTextFormat.S,
              isReverse: true,
              autoStart: false,
              onStart: () {
                setState(() {
                  isTimerRunning = true;
                  isResendAvailable = false;

                });
              },
              onComplete: () {
                setState(() {
                  isTimerRunning = false;
                  isResendAvailable = true;
                  hasError = false;
                  textEditingController.clear();
                });
              },
            ),
            const SizedBox(height: 50),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  AppStrings.kDonReceiveCode,
                  style: TextStyle(
                    color: ColorManager.secondary,
                    fontFamily: FontConstants.fontFamily,
                    fontWeight: FontWeightManager.medium,
                    decoration: TextDecoration.underline,
                    fontStyle: FontStyle.italic,
                    fontSize: ScreenUtil().setSp(AppSize.s12),
                  ),
                ),
                TextButton(
                  onPressed:  isResendAvailable
                      ? () {
                    _forgotPasswordController.resendOTP();
                    snackBar("OTP resend!!");
                    _timerController.restart();
                    setState(() {
                      isTimerRunning = true;
                      isResendAvailable = false;
                    });
                  }
                      : null, // ✅ disable when timer running disable while timer running
                  child: Text(
                    "RESEND",
                    style: getmediumStyle(color: isResendAvailable
                        ? ColorManager.primary
                        : Colors.grey,),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
