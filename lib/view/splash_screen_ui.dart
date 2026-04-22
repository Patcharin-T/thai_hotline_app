import 'package:flutter/material.dart';
import 'package:thai_hotline_app/view/home_ui.dart';

class SplashScreenUi extends StatefulWidget {
  const SplashScreenUi({super.key});

  @override
  State<SplashScreenUi> createState() => _SplashScreenUiState();
}

class _SplashScreenUiState extends State<SplashScreenUi> {
  @override
  void initState() {
    // หน่วงเวลา 3 วินาที ก่อนที่จะนำทางไปยังหน้าหลักของแอปแบบย้อนกลับไม่ได้
    Future.delayed(
      Duration(seconds: 3), //หน่วงเวลา 3 วินาที
      (){
        Navigator.pushReplacement(
          context, 
          MaterialPageRoute(
            builder: (context) => HomeUi(),
            ),
          );
      }
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:  const Color.fromARGB(255, 18, 42, 65),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container( //ใช้ Container ครอบโลโก้เพื่อสร้างเงา
              decoration: BoxDecoration(
                shape: BoxShape.circle, //ให้กล่องเป็นวงกลม
                boxShadow: [ //ใส่เงา
                 BoxShadow(
                    color: const Color.fromARGB(255, 48, 47, 47)
                        .withOpacity(0.3), // ความเข้มเงา

                    blurRadius: 15, // 🔥 ความฟุ้งของเงา (ยิ่งมากยิ่งนุ่ม)

                    offset: Offset(0, 8), // 🔥 ตำแหน่งเงา (ลงล่าง)
                  ),
                ],
              ),
              child: ClipOval(
                child: Image.asset(
                  'assets/images/logo.png',
                  width: 200,
                  height: 200,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SizedBox(height: 30),
            
            //ส่วนของข้อความ
            Text(
              'THAI HOTLINE APP',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            SizedBox(height: 10),
            Text(
              'สายด่วน',
              style: TextStyle(
                fontSize: 18,
                color: Colors.white,
              ),
            ),
            SizedBox(height: 20),

            //ส่วนของProgress
            CircularProgressIndicator(
              color: Colors.white,
            ),
            SizedBox(height: 100),
          ],
        ),
      ),
    );
  }
}
