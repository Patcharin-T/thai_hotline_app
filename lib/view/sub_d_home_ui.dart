import 'package:flutter/material.dart';
import 'package:thai_hotline_app/models/hotline_model.dart';
import 'package:url_launcher/url_launcher.dart';

class SubDHomeUi extends StatefulWidget {
  const SubDHomeUi({super.key});

  @override
  State<SubDHomeUi> createState() => _SubDHomeUiState();
}

class _SubDHomeUiState extends State<SubDHomeUi> {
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
        title: 'ไฟฟ้านครหลวง', phone: '1130', image: 'assets/images/mea.png'),
    Hotline(
        title: 'ไฟฟ้าส่วนภูมิภาค',
        phone: '1129',
        image: 'assets/images/pea.png'),
    Hotline(
        title: 'ไฟฟ้าฝ่ายผลิต', phone: '1416', image: 'assets/images/egat.png'),
    Hotline(
        title: 'การปะปานครหลวง', phone: '1125', image: 'assets/images/mwa.png'),
    Hotline(title: 'การปะปาส่วนภูมิภาค', phone: '1662', image: 'assets/images/pwa.jpg'),
    Hotline(title: 'TRUE', phone: '1242', image: 'assets/images/true.png'),
    Hotline(
        title: 'DTAC',
        phone: '1678',
        image: 'assets/images/dtac.png'),
    Hotline(title: 'AIS', phone: '1175', image: 'assets/images/ais.jpg'),
    Hotline(
        title: 'TOT',
        phone: '1100',
        image: 'assets/images/tot.png'),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      body: ListView.builder(
        //ใช้Listviewเพื่อให้หน้าจอสกอได้และรองรับข้อมูลเยอะๆ
        padding: const EdgeInsets.all(20),
        itemCount: hotlineList.length + 1,
        itemBuilder: (context, index) {
          //ส่วนของheader
          if (index == 0) {
            return Column(
              children: [
                // ส่วนของหัวข้อ
                Text(
                  'สายด่วน\nสาธารณูปโภค',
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
                  'assets/images/utility.png',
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
