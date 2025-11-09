import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../res/assets/image_assets.dart';
import '../../../../res/colors/app_color.dart';
import '../../../../widgets/custom_button.dart';
import '../../../../widgets/custom_input_widget.dart';
import '../controllers/auth_controller.dart';

class ChangePasswordView extends StatefulWidget {
  const ChangePasswordView({super.key});

  @override
  State<ChangePasswordView> createState() => _ChangePasswordViewState();
}

class _ChangePasswordViewState extends State<ChangePasswordView> {
  final AuthController authController = Get.find<AuthController>();
  final TextEditingController confirmPasswordController =
      TextEditingController();
  final RxBool toggle1 = true.obs;
  final RxBool toggle2 = true.obs;
  final String? origin = Get.arguments?['origin'] as String?;

  @override
  void dispose() {
    confirmPasswordController.dispose();
    super.dispose();
  }

  String? validatePassword(String password, String confirmPassword) {
    if (password != confirmPassword) {
      return 'Passwords do not match. Please enter the same password in both fields.';
    }
    if (password.length < 8) {
      return 'Password must be at least 8 characters long.';
    }
    if (!RegExp(r'[A-Z]').hasMatch(password)) {
      return 'Password must contain at least one uppercase letter.';
    }
    if (!RegExp(r'[a-z]').hasMatch(password)) {
      return 'Password must contain at least one lowercase letter.';
    }
    if (!RegExp(r'[0-9]').hasMatch(password)) {
      return 'Password must contain at least one digit.';
    }
    if (!RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(password)) {
      return 'Password must contain at least one special character.';
    }
    return null;
  }

  Future<void> onSavePassword() async {
    final password = authController.setPasswordController.text;
    final confirmPassword = confirmPasswordController.text;
    final error = validatePassword(password, confirmPassword);

    if (error != null) {
      Get.snackbar(
        'Error',
        error,
        backgroundColor: Colors.red,
        colorText: Colors.white,
        duration: const Duration(seconds: 4),
      );
      return;
    }

    await authController.setPassword();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        appBar: AppBar(
          leading: IconButton(
            onPressed: () {
              Get.back();
            },
            icon: const Icon(Icons.arrow_back, color: AppColor.textColor),
          ),
          title: Text(
            origin == 'Signup' ? 'Set Password' : 'Reset Password',
            style: const TextStyle(color: AppColor.textColor, fontSize: 25),
          ),
          centerTitle: true,
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 50.h),
              const Text(
                'New Password *',
                style: TextStyle(
                  color: AppColor.textColor,
                  fontSize: 16,
                  fontFamily: 'Roboto',
                  fontWeight: FontWeight.w500,
                  letterSpacing: 0.65,
                ),
              ),
              SizedBox(height: 8.h),
              CustomInputWidget(
                hintText: 'Password',
                obscureText: true,
                onChanged: (value) => (),
                leading: true,
                leadingIcon: ImageAssets.password,
                textEditingController: authController.setPasswordController,
                leadingHeight: 18,
                leadingWidth: 14,
              ),
              SizedBox(height: 14.h),
              const Text(
                'Confirm New Password *',
                style: TextStyle(
                  color: AppColor.textColor,
                  fontSize: 16,
                  fontFamily: 'Roboto',
                  fontWeight: FontWeight.w500,
                  letterSpacing: 0.65,
                ),
              ),
              SizedBox(height: 8.h),
              CustomInputWidget(
                hintText: 'Confirm Password',
                obscureText: true,
                onChanged: (value) => (),
                leading: true,
                leadingIcon: ImageAssets.password,
                leadingHeight: 18,
                leadingWidth: 14,
                textEditingController: confirmPasswordController,
              ),
              SizedBox(height: 16.h),
              Padding(
                padding: EdgeInsets.only(right: 15.w),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        authController.isRemembered.toggle();
                      },
                      child: Obx(
                        () => Container(
                          width: 17,
                          height: 17,
                          decoration: BoxDecoration(
                            color:
                                authController.isRemembered.value
                                    ? AppColor.defaultColor
                                    : Colors.transparent,
                            border: Border.all(
                              color:
                                  authController.isRemembered.value
                                      ? Colors.transparent
                                      : AppColor.textGreyColor,
                            ),
                          ),
                          child: Center(
                            child: Icon(
                              Icons.check,
                              color:
                                  authController.isRemembered.value
                                      ? AppColor.textWhiteColor
                                      : Colors.transparent,
                              size: 14,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    const Text(
                      'Remember me',
                      style: TextStyle(
                        color: AppColor.textColor,
                        fontSize: 12,
                        fontFamily: 'Roboto',
                        fontWeight: FontWeight.w500,
                        letterSpacing: 0.50,
                      ),
                    ),
                    const Spacer(),
                  ],
                ),
              ),
              SizedBox(height: 36.h),
              Obx(
                () => CustomButton(
                  title: 'Save Password',
                  fontWeight: FontWeight.w700,
                  onPress:
                      authController.isLoading.value ? null : onSavePassword,
                  loading: authController.isLoading.value,
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
