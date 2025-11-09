
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../res/assets/image_assets.dart';
import '../../../../res/colors/app_color.dart';
import '../../../../widgets/custom_button.dart';
import '../../../../widgets/custom_input_widget.dart';
import '../controllers/auth_controller.dart';
import 'forget_password_view.dart';
import 'sign_up_view.dart';

class AuthView extends GetView<AuthController> {
  const AuthView({super.key});

  @override
  Widget build(BuildContext context) {
    final isKeyboardOpen = MediaQuery.of(context).viewInsets.bottom != 0;
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        body: SafeArea(
          child: Stack(
            children: [
              // Positioned(
              //   top: 40.h,
              //   left: 0,
              //   right: 0,
              //   child: SizedBox(
              //     height: 300,
              //     width: 300,
              //     child: SvgPicture.asset(ImageAssets.login, fit: BoxFit.fill),
              //   ),
              // ),

              AnimatedPositioned(
                duration: Duration(milliseconds: 200),
                curve: Curves.easeIn,
                top: isKeyboardOpen ? 50.h : 290.h,
                left: 0,
                right: 0,
                bottom: 0,
                child: ListView(
                  padding: EdgeInsets.symmetric(horizontal: 35.w),
                  children: [
                    SizedBox(height: 20.h),
                    Text(
                      'Welcome back!',
                      style: TextStyle(
                        color: AppColor.textColor,
                        fontSize: 27,
                        fontFamily: 'Roboto',
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.20,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 5.h),
                    Text(
                      'Login to your account',
                      style: TextStyle(
                        color: AppColor.textGreyColor,
                        fontSize: 16,
                        fontFamily: 'Roboto',
                        fontWeight: FontWeight.w400,
                        letterSpacing: 0.70,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 20.h),
                    CustomInputWidget(
                      hintText: 'user@mail.com',
                      textEditingController: controller.emailController,
                      onChanged: (value) => (),
                      leading: true,
                      leadingIcon: ImageAssets.mail,
                    ),
                    SizedBox(height: 17.h),
                    CustomInputWidget(
                      hintText: 'Password',
                      obscureText: true,
                      textEditingController: controller.passwordController,
                      onChanged: (value1) => (),
                      leading: true,
                      leadingIcon: ImageAssets.password,
                      leadingHeight: 18,
                      leadingWidth: 14,
                    ),
                    SizedBox(height: 16.h),
                    Padding(
                      padding: EdgeInsets.only(right: 15.w),
                      child: Row(
                        children: [
                          GestureDetector(
                            onTap: () {
                              controller.isRemembered.toggle();
                            },
                            child: Obx(
                              () => Container(
                                width: 17,
                                height: 17,
                                decoration: BoxDecoration(
                                  color:
                                      controller.isRemembered.value
                                          ? AppColor.defaultColor
                                          : Colors.transparent,
                                  border: Border.all(
                                    color:
                                        controller.isRemembered.value
                                            ? Colors.transparent
                                            : AppColor.textGreyColor,
                                  ),
                                ),
                                child: Center(
                                  child: Icon(
                                    Icons.check,
                                    color:
                                        controller.isRemembered.value
                                            ? AppColor.textWhiteColor
                                            : Colors.transparent,
                                    size: 14,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(width: 10),
                          Text(
                            'Remember me',
                            style: TextStyle(
                              color: AppColor.textColor,
                              fontSize: 12,
                              fontFamily: 'Roboto',
                              fontWeight: FontWeight.w500,
                              letterSpacing: 0.50,
                            ),
                          ),
                          Spacer(),
                          InkWell(
                            onTap: () {
                              Get.to(
                                ForgetPasswordView(),
                                transition: Transition.rightToLeft,
                              );
                            },
                            child: Text(
                              'Forget Password?',
                              style: TextStyle(
                                color: AppColor.defaultColor,
                                fontSize: 12,
                                fontFamily: 'Roboto',
                                fontWeight: FontWeight.w600,
                                decoration: TextDecoration.underline,
                                letterSpacing: 0.50,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 50.h),
                    Obx(
                          () => CustomButton(
                        title: 'Login',
                        onPress: controller.isLoading.value ? null : controller.login,
                        loading: controller.isLoading.value,
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w700,
                        radius: 30.r,
                      ),
                    ),
                    SizedBox(height: 20.h),
                    Row(
                      spacing: 12.w,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Don’t have account?',
                          style: TextStyle(
                            color: AppColor.textColor,
                            fontSize: 14,
                            fontFamily: 'Roboto',
                            fontWeight: FontWeight.w500,
                            letterSpacing: 0.60,
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            Get.to(
                              SignUpView(),
                              transition: Transition.rightToLeft,
                            );
                          },
                          child: Text(
                            'Register',
                            style: TextStyle(
                              color: AppColor.defaultColor,
                              fontSize: 16,
                              fontFamily: 'Roboto',
                              fontWeight: FontWeight.w600,
                              decorationColor: AppColor.defaultColor,
                              decoration: TextDecoration.underline,
                              letterSpacing: 0.70,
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
      ),
    );
  }
}
