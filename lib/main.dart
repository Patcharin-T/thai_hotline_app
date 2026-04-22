import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:thai_hotline_app/view/splash_screen_ui.dart';

// ส่วนที่1 Import
void main() {
  runApp(
    //เรียกใช้งานคลาสที่เรียกใช้ Widget หลักของแอปพลิเคชัน
    ThaiHotlineApp()
  );
}

// ส่วนที่2 ----------------------
class ThaiHotlineApp extends StatefulWidget {
  const ThaiHotlineApp({super.key});

  @override
  State<ThaiHotlineApp> createState() => _ThaiHotlineAppState();
}

class _ThaiHotlineAppState extends State<ThaiHotlineApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashScreenUi(),
      theme: ThemeData(
        textTheme: GoogleFonts.promptTextTheme( // ใช้ Google Fonts Prompt เป็นฟอนต์หลักของแอป
          Theme.of(context).textTheme,
        ),
      ),
    );
  }
}
