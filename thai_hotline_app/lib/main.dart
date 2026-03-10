import 'package:flutter/material.dart';
import 'package:thai_hotline_app/views/splash_screen_ui.dart'; // อย่าลืม Import ไฟล์นี้ให้ถูกต้อง

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Thai Hotline App',
      // นี่คือจุดสำคัญ: กำหนดหน้าแรกเป็น SplashScreenUI
      home: const SplashScreenUI(), 
    );
  }
}