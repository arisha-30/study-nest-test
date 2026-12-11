import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'view/api_service.dart';
import 'view/login_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  Get.put(ApiService(), permanent: true);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'BookNest',
      home: LoginScreen(),
    );
  }
}