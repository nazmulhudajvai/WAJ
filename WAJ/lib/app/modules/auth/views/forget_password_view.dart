import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import '../../../../res/assets/image_assets.dart';
import '../../../../res/colors/app_color.dart';
import '../../../../widgets/custom_button.dart';
import '../../../../widgets/custom_input_widget.dart';
import '../controllers/auth_controller.dart';

class ForgetPasswordView extends GetView<AuthController> {
  ForgetPasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Get.back();
          },
          icon: Icon(Icons.arrow_back),
        ),
        title: Text('Forget Password', style: TextStyle(fontSize: 25)),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 30),
            SvgPicture.asset(
              ImageAssets.mail, // Provide the path to your SVG asset
              width: 80, // Set width of the icon
              height: 80, // Set height of the icon
              // Optional: Set the color of the SVG icon
            ),
            SizedBox(height: 10),
            Text(
              'Enter your email address to reset your password',
              style: TextStyle(
                fontSize: 18,
                letterSpacing: 1.2,
                fontWeight: FontWeight.w400,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 20),
            CustomInputWidget(
              hintText: 'user@mail.com',
              leading: true,
              leadingIcon: ImageAssets.mail,
              textEditingController: controller.forgetEmailController,
              onChanged:
                  (value) => controller.forgetEmailController.text = value,
            ),
            SizedBox(height: 20),
            Align(
              alignment: Alignment.topLeft,
              child: Text(
                'We will sent a email to verify.....',
                style: TextStyle(
                  color: AppColor.textColor,
                  fontSize: 14,
                  fontFamily: 'Roboto',
                  fontWeight: FontWeight.w500,
                  letterSpacing: 0.60,
                ),
              ),
            ),
            SizedBox(height: 30),
            Obx(() =>
              controller.isLoading.value
                  ? const Center(child: CircularProgressIndicator())
                  : CustomButton(
                onPress: () async {
                  if (controller
                      .forgetEmailController
                      .text
                      .isNotEmpty) {
                    controller.forget();
                  } else {
                    Get.snackbar(
                      'Error',
                      'Please enter an email',
                      snackPosition: SnackPosition.BOTTOM,
                      backgroundColor: Colors.red,
                      colorText: Colors.white,
                      duration: const Duration(seconds: 3),
                    );
                  }
                },
                title: 'Continue',
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
