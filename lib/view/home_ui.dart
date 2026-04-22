import 'package:flutter/material.dart';
import 'package:thai_hotline_app/view/about_ui.dart';
import 'package:thai_hotline_app/view/sub_a_home_ui.dart';
import 'package:thai_hotline_app/view/sub_b_home_ui.dart';
import 'package:thai_hotline_app/view/sub_c_home_ui.dart';
import 'package:thai_hotline_app/view/sub_d_home_ui.dart';

class HomeUi extends StatefulWidget {
  const HomeUi({super.key});

  @override
  State<HomeUi> createState() => _HomeUiState();
}

class _HomeUiState extends State<HomeUi> {
  //สร้างตัวแปรเพื่อเก็บสถานะของการเลือกใน BottomNavigationBar
  int selectedIndex = 0;

  //สร้างรายการของหน้าที่จะแสดงเมื่อเลือกใน BottomNavigationBar
  List subPage = [
    SubAHomeUi(),
    SubBHomeUi(),
    SubCHomeUi(),
    SubDHomeUi(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ส่วนของ AppBar
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 18, 42, 65),
        title: Text(
          'สายด่วน THAILAND',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        // ส่วนของปุ่ม info
        actions: [
          IconButton(
            icon: Icon(Icons.info_outline, color: Colors.white),
            //ทำให้กดปุ่ม Info ได้
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => AboutUi(),
                ),
              );
            },
          ),
        ],
      ),
      body: subPage[selectedIndex], //แสดงหน้าที่เลือกใน BottomNavigationBar
      // ส่วนของ BottomNavigationBar
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex, //กำหนดสถานะของการเลือก
        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        selectedItemColor: const Color.fromARGB(255, 18, 42, 65),
        unselectedItemColor: Colors.grey,
        showSelectedLabels: false,
        items: [
          BottomNavigationBarItem(
            icon: Icon(
              Icons.directions_car,
            ),
            label: 'การเดินทาง',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.sos,
            ),
            label: 'อุบัติเหตุ-เหตุฉุกเฉิน',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.account_balance,
            ),
            label: 'ธนาคาร',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.electric_bolt,
            ),
            label: 'สาธารณูปโภค',
          ),
        ],
      ),
    );
  }
}
