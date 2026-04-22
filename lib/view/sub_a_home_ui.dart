import 'package:flutter/material.dart';
import 'package:thai_hotline_app/models/hotline_model.dart';
import 'package:url_launcher/url_launcher.dart';

class SubAHomeUi extends StatefulWidget {
  const SubAHomeUi({super.key});

  @override
  State<SubAHomeUi> createState() => _SubAHomeUiState();
}

class _SubAHomeUiState extends State<SubAHomeUi> {
  //Method โทรออก
  Future<void> _makePhoneCall(String phoneNumber) async {
    final Uri launchUri = Uri(
      scheme: 'tel',
      path: phoneNumber,
    );
    await launchUrl(launchUri);
  }

  // List เก็บข้อมูลสายด่วน (มาจากไฟล์model)
  final List<Hotline> hotlineList = [
    Hotline(
        title: 'กรมทางหลวงชนบท', phone: '1146', image: 'assets/images/ddr.png'),
    Hotline(
        title: 'ตำรวจท่องเที่ยว',
        phone: '1155',
        image: 'assets/images/tpb.png'),
    Hotline(
        title: 'ตำรวจทางหลวง', phone: '1193', image: 'assets/images/hpd.png'),
    Hotline(
        title: 'ข้อมูลการจราจร', phone: '1197', image: 'assets/images/tp.jpg'),
    Hotline(title: 'ขสมก.', phone: '1348', image: 'assets/images/bmta.png'),
    Hotline(title: 'บขส.', phone: '1490', image: 'assets/images/tcl.png'),
    Hotline(
        title: 'เส้นทางบนทางด่วน',
        phone: '1543',
        image: 'assets/images/exat.png'),
    Hotline(title: 'กรมทางหลวง', phone: '1586', image: 'assets/images/doh.png'),
    Hotline(
        title: 'การรถไฟแห่งประเทศไทย',
        phone: '1690',
        image: 'assets/images/srt.png'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      body: ListView.builder( //ใช้Listviewเพื่อให้หน้าจอสกอได้และรองรับข้อมูลเยอะๆ
        padding: const EdgeInsets.all(20),
        itemCount: hotlineList.length + 1,
        itemBuilder: (context, index) {
          //ส่วนของheader
          if (index == 0) {
            return Column(
              children: [
                // ส่วนของหัวข้อ
                Text(
                  'สายด่วน\nการเดินทาง',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w700,
                    height: 1.4,
                    color: Color(0xFF1B2A41),
                  ),
                ),

                SizedBox(height: 20),

                // ส่วนของรูปภาพ
                Image.asset(
                  'assets/images/road.png',
                  width: 160,
                ),

                SizedBox(height: 30),
              ],
            );
          }

          final item = hotlineList[index - 1];
          return buildItem(item);
        },
      ),
    );
  }

  //ส่วนของการ์ดข้อมูล
  Widget buildItem(Hotline item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.symmetric(
          horizontal: 16, vertical: 14), //ใส่ระยะห่างของแต่ละการ์ด
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20), //ใส่มุมโค้งของการ์ด
        boxShadow: [
          //ใส่เงาให้การ์ด
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 15,
            offset: Offset(0, 8),
          ),
        ],
      ),

      //ส่วนของรูปโลโก้ของแต่ละการ์ด
      child: Row(
        children: [
          Container(
            width: 50,
            height: 50,
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
              //พื้นหลังของโลโก้
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(12),
            ),
            child: Image.asset(item.image),
          ),

          SizedBox(width: 16),

          //ส่วนของข้อมูลในการ์ด
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                //ชื่อของแต่ละหน่วยงาน
                Text(
                  item.title,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF1B2A41),
                  ),
                ),

                SizedBox(height: 4),

                //เบอร์โทร
                Text(
                  item.phone,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),

          //ส่วนของปุ่มโทรออก และทำให้สามารถโทรออกได้จริง
          GestureDetector(
            onTap: () {
              _makePhoneCall(item.phone);
            },
            child: Container(
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Color(0xFF1B2A41), //
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.phone,
                color: Colors.white,
                size: 18,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
