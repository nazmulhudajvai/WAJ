import 'dart:io';


import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'app/modules/auth/controllers/auth_controller.dart';
import 'app/modules/home/controllers/home_controller.dart';
import 'app/modules/splash/controllers/splash_controller.dart';
import 'app/routes/app_pages.dart';
import 'firebase_options.dart';
import 'res/components/api_service.dart';
import 'res/components/notification_service.dart';

/// 👇 Accept all certificates (use carefully — not for production)
class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      ..badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
  }
}

/// 👇 Background FCM handler
@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    debugPrint('📩 Background message received: ${message.data}');
  } catch (e, stackTrace) {
    debugPrint('❌ Error in background message handler: $e');
    debugPrint('Stack trace: $stackTrace');
  }
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  /// ✅ Allow custom certificates (optional)
  HttpOverrides.global = MyHttpOverrides();

  try {
    /// ✅ Initialize Firebase
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );

    /// ✅ Setup Firebase Messaging
    FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);

    /// ✅ Handle initial message if app opened from notification
    final initMsg = await FirebaseMessaging.instance.getInitialMessage();
    if (initMsg != null) {
      NotificationService.initialMessage = initMsg;
    }

    debugPrint('✅ Firebase initialized successfully');
  } catch (e) {
    debugPrint('❌ Error initializing Firebase: $e');
  }

  /// ✅ Inject GetX services/controllers BEFORE running the app
  Get.put(ApiService());
  Get.put(AuthController());
  Get.put(SplashController());
  Get.put(HomeController());

  /// ✅ Wrap app with ScreenUtilInit
  runApp(
    ScreenUtilInit(
      designSize: const Size(390, 844), // match your Figma base design
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return GetMaterialApp(
          title: "Dog Application",
          debugShowCheckedModeBanner: false,
          initialRoute: AppPages.INITIAL,
          getPages: AppPages.routes,
          theme: ThemeData(
            scaffoldBackgroundColor: Colors.white,
            useMaterial3: true,
          ),
        );
      },
    ),
  );
}
