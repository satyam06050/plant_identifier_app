import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'screens/splash_screen.dart';
import 'theme/app_theme.dart';
import 'controllers/app_controller.dart';

void main() {
  // Initialize app controller
  Get.put(AppController());
  runApp(PlantIdentifierApp());
}

class PlantIdentifierApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Plant Identifier',
      theme: AppTheme.lightTheme,
      home: SplashScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
