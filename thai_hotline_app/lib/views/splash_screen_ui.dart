import 'package:flutter/material.dart';
import 'package:thai_hotline_app/views/home_ui.dart';
import 'package:thai_hotline_app/views/sub_a_home_ui.dart';

class SplashScreenUI extends StatefulWidget {
  const SplashScreenUI({super.key});

  @override
  State<SplashScreenUI> createState() => _SplashScreenUIState();
}

class _SplashScreenUIState extends State<SplashScreenUI> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const HomeUI()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // เปลี่ยนสีพื้นหลังได้ตามต้องการในส่วนของ backgroundColor
      backgroundColor: Colors.grey[300],
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
         // เรียกใช้ Widget Background ที่เราสร้างไว้
            Image.asset(
              "assets/images/user.png",
              width: 200, // ปรับขนาดความกว้างได้ตามชอบ
              height: 200, // ปรับขนาดความสูงได้ตามชอบ
              fit: BoxFit.contain,
            ),
            
            const SizedBox(height: 30), // ระยะห่างระหว่างภาพกับตัวอักษร

            // --- THAI HOTLINE APP ---
            Stack(
              children: [
                Text(
                  'THAI HOTLINE APP',
                  style: TextStyle(
                    fontSize: 35,
                    fontWeight: FontWeight.bold,
                    foreground: Paint()
                      ..style = PaintingStyle.stroke
                      ..strokeWidth = 4
                      ..color = const Color.fromARGB(255, 0, 0, 0),
                  ),
                ),
                const Text(
                  'THAI HOTLINE APP',
                  style: TextStyle(
                    fontSize: 35,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 5),

            // --- สายด่วน ---
            Stack(
              children: [
                Text(
                  'สายด่วน',
                  style: TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                    foreground: Paint()
                      ..style = PaintingStyle.stroke
                      ..strokeWidth = 3
                      ..color = Colors.white,
                  ),
                ),
                const Text(
                  'สายด่วน',
                  style: TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                    color: Color.fromARGB(255, 5, 0, 0),
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 25),
            
            const CircularProgressIndicator(
              color: Color.fromARGB(255, 51, 61, 67),
            ),
          ],
        ),
      ),
    );
  }
}