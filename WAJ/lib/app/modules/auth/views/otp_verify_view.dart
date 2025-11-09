import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import '../../../../res/colors/app_color.dart';
import '../../../../widgets/custom_button.dart';
import '../controllers/auth_controller.dart';

class OtpVerifyView extends StatefulWidget {
  const OtpVerifyView({super.key});

  @override
  State<OtpVerifyView> createState() => _OtpVerifyViewState();
}

class _OtpVerifyViewState extends State<OtpVerifyView> {
  final AuthController authController = Get.find<AuthController>();
  final RxInt secondsRemaining = 60.obs;
  final RxString formattedTime = '01:00'.obs;
  Timer? timer;
  final FocusNode _pinFocusNode = FocusNode();
  final TextEditingController _otpController = TextEditingController();

  @override
  void initState() {
    super.initState();
    startTimer();
    _otpController.clear();
  }

  @override
  void dispose() {
    // Unfocus to prevent focus-related operations post-disposal
    _pinFocusNode.unfocus();
    // Delay disposal to allow pending operations to complete
    Future.microtask(() {
      timer?.cancel();
      _pinFocusNode.dispose();
      _otpController.dispose();
    });
    super.dispose();
  }

  void startTimer() {
    secondsRemaining.value = 60;
    timer?.cancel();
    timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (secondsRemaining.value > 0 && mounted) {
        secondsRemaining.value--;
        final minutes = (secondsRemaining.value ~/ 60).toString().padLeft(2, '0');
        final seconds = (secondsRemaining.value % 60).toString().padLeft(2, '0');
        formattedTime.value = '$minutes:$seconds';
      } else {
        t.cancel();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Get.back();
          },
          icon: Icon(Icons.arrow_back, color: AppColor.textColor),
        ),
        title: Text(
          'Verification',
          style: TextStyle(
            color: AppColor.textColor,
            fontSize: 20.sp,
            fontFamily: 'Roboto',
            fontWeight: FontWeight.w500,
            letterSpacing: 1,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 30.w),
              child: Column(
                children: [
                  SizedBox(height: 50.h),
                  Text(
                    'We have sent you an activation code.',
                    style: TextStyle(
                      color: AppColor.textColor,
                      fontSize: 16.sp,
                      fontFamily: 'Roboto',
                      fontWeight: FontWeight.w500,
                      letterSpacing: 0.80,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 16.h),
                  Text(
                    'An SMS has been sent to ${authController.signupEmail.value} containing a code to activate your account',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: const Color(0xFF666666),
                      fontSize: 12.sp,
                      fontFamily: 'DM Sans',
                      fontWeight: FontWeight.w400,
                      letterSpacing: 0.60,
                    ),
                  ),
                  SizedBox(height: 15.h),
                  Text(
                    'Enter verification code',
                    style: TextStyle(
                      color: AppColor.textColor,
                      fontSize: 14.sp,
                      fontFamily: 'Roboto',
                      fontWeight: FontWeight.w500,
                      letterSpacing: 0.70,
                    ),
                  ),
                  SizedBox(height: 40.h),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 15.w),
              child: SizedBox(
                height: 53.h,
                width: double.infinity,
                child: PinCodeTextField(
                  appContext: context,
                  length: 6,
                  textStyle: TextStyle(fontSize: 18.sp),
                  animationType: AnimationType.fade,
                  cursorColor: AppColor.textColor,
                  pinTheme: PinTheme(
                    shape: PinCodeFieldShape.circle,
                    fieldHeight: 48.5.h,
                    fieldWidth: 48.5.w,
                    activeColor: AppColor.defaultColor,
                    selectedColor: AppColor.textColor,
                    inactiveColor: AppColor.inactiveTrack,
                  ),
                  animationDuration: const Duration(milliseconds: 300),
                  enableActiveFill: false,
                  keyboardType: TextInputType.number,
                  controller: _otpController,
                  focusNode: _pinFocusNode,
                  onChanged: (value) {
                    // Sync with AuthController if needed
                    authController.otpController.text = value;
                  },
                  onCompleted: (value) {
                    authController.updateOtp(value);
                  },
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 30.w),
              child: Column(
                children: [
                  SizedBox(height: 15.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Didn’t receive a code? ',
                        style: TextStyle(
                          color: AppColor.textColor,
                          fontSize: 15.sp,
                          fontFamily: 'Roboto',
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.60,
                        ),
                      ),
                      Obx(() => InkWell(
                        onTap: secondsRemaining.value == 0
                            ? () {
                          // authController.resendOtp();
                          startTimer();
                        }
                            : null,
                        child: Text(
                          'Resend',
                          style: TextStyle(
                            color: secondsRemaining.value == 0
                                ? AppColor.defaultColor
                                : AppColor.textColor,
                            fontWeight: secondsRemaining.value == 0
                                ? FontWeight.bold
                                : FontWeight.w600,
                            fontSize: 14.sp,
                            fontFamily: 'DM Sans',
                            letterSpacing: 0.60,
                          ),
                        ),
                      )),
                    ],
                  ),
                  SizedBox(height: 5.h),
                  Obx(() => Text(
                    'Resend available in ${formattedTime.value}',
                    style: TextStyle(
                      color: AppColor.defaultColor,
                      fontSize: 15.sp,
                      fontFamily: 'DM Sans',
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.60,
                    ),
                    textAlign: TextAlign.center,
                  )),
                  SizedBox(height: 50.h),
                  Obx(() => CustomButton(
                    title: 'Continue',
                    buttonColor: authController.isOtpVerified.value
                        ? AppColor.defaultColor
                        : AppColor.subTitleColor,
                    borderColor: AppColor.borderareaColor,
                    textColor: authController.isOtpVerified.value
                        ? AppColor.textWhiteColor
                        : AppColor.textWhiteColor,
                    onPress: () async {
                      if (authController.isOtpVerified.value) {
                        authController.isOtpVerified.toggle();
                        // Sync with AuthController
                        authController.otpController.text = _otpController.text;
                        await authController.verifyOtp();
                      } else {
                        Get.snackbar(
                          'Error',
                          'Please enter a valid 6-digit OTP',
                          backgroundColor: Colors.red,
                          colorText: Colors.white,
                        );
                      }
                    },
                  )),
                  SizedBox(height: 10.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Already have an account?',
                        style: TextStyle(
                          fontSize: 18.sp,
                          color: AppColor.textColor,
                        ),
                      ),
                      InkWell(
                        onTap: () => Get.off(() => const AuthView()),
                        child: Text(
                          ' Login',
                          style: TextStyle(
                            fontSize: 19.sp,
                            color: AppColor.defaultColor,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20.h),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Placeholder for AuthView; replace with actual import
class AuthView extends StatelessWidget {
  const AuthView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: Text('Auth View')));
  }
}