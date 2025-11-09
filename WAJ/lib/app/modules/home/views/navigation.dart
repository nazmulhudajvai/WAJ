
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_nav_bar/google_nav_bar.dart';

import '../../../../res/colors/app_color.dart';
import '../../add/views/add_view.dart';
import '../../auth/controllers/auth_controller.dart';
import '../../buddies/views/buddies_view.dart';
import '../../chats/views/chats_view.dart';
import '../../map/views/map_view.dart';
import '../../profile/views/profile_view.dart';
import '../../rent/views/rent_view.dart';
import '../controllers/home_controller.dart';
import 'home_view.dart';

class Navbar extends GetView<HomeController> {
  const Navbar({super.key});

  @override
  Widget build(BuildContext context) {
    final AuthController authController = Get.find<AuthController>();
    debugPrint("Your role is ${authController.selectedRole.value}");
    final String role = authController.selectedRole.value;

    final pages = [
       HomeView(),
      RentView(),
      ChatsView(),
      ProfileView(),
    ];

    return Scaffold(
      body: Obx(() => pages[controller.currentIndex.value]),
      bottomNavigationBar: Obx(
            () => Padding(
              padding: EdgeInsets.all(18.0),
              child: Container(
                        decoration: BoxDecoration(borderRadius: BorderRadius.circular(100.r),
              color: Color(0xff99999940).withOpacity(.22),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 8,
                ),
              ],
                        ),
                        child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
              child: GNav(
                gap: 8,
                color: AppColor.textColor,
                activeColor: AppColor.defaultColor,
                tabBackgroundColor: AppColor.containerColor3,
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
                selectedIndex: controller.currentIndex.value,
                onTabChange: (index) => controller.currentIndex.value = index,
                tabs: [
                  GButton(
                    icon: Icons.home_rounded,
                    text: 'Home',
                    iconActiveColor: AppColor.defaultColor,
                    textColor: AppColor.defaultColor,
                  ),
                  GButton(
                    icon: Icons.house_outlined,
                    text: 'Rent',
                    iconActiveColor: AppColor.defaultColor,
                    textColor: AppColor.defaultColor,
                  ),
                  GButton(
                    icon: Icons.chat_bubble_outline_sharp,
                    text: 'Chats',
                    iconActiveColor: AppColor.defaultColor,
                    textColor: AppColor.defaultColor,
                  ),

                  GButton(
                    icon: Icons.person_outline,
                    text: 'Profile',
                    iconActiveColor: AppColor.defaultColor,
                    textColor: AppColor.defaultColor,
                  ),
                ],
              ),
                        ),
                      ),
            ),
      ),
    );
  }
}
