import 'package:flutter/material.dart';
import 'package:thai_hotline_app/models/hotline_model.dart';
import 'package:url_launcher/url_launcher.dart';

class SubCHomeUi extends StatefulWidget {
  const SubCHomeUi({super.key});

  @override
  State<SubCHomeUi> createState() => _SubCHomeUiState();
}

class _SubCHomeUiState extends State<SubCHomeUi> {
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
        title: 'ธนาคารกรุงเทพ', phone: '1333', image: 'assets/images/bk.png'),
    Hotline(
        title: 'ธนาคารธอส',
        phone: '02-645-9000',
        image: 'assets/images/gh.png'),
    Hotline(
        title: 'ธนาคารออมสิน', phone: '1115', image: 'assets/images/gs.png'),
    Hotline(
        title: 'ธนาคารไทยพาณิชย์',
        phone: '02-777-7777',
        image: 'assets/images/scb.png'),
    Hotline(
        title: 'ธนาคารกสิกรไทย',
        phone: '02-888-8888',
        image: 'assets/images/ksk.png'),
    Hotline(
        title: 'ธนาคารเกียรตินาคิน',
        phone: '02-165-5555',
        image: 'assets/images/knk.png'),
    Hotline(
        title: 'ธนาคารไทยเครดิต',
        phone: '02-697-5454',
        image: 'assets/images/tc.png'),
    Hotline(
        title: 'ธนาคารกรุงศรี', phone: '1572', image: 'assets/images/ks.jpg'),
    Hotline(
        title: 'ธนาคารยูโอบี',
        phone: '02-285-1555',
        image: 'assets/images/uob.png'),
    Hotline(
        title: 'ธนาคารทีเอ็มบีธนชาต',
        phone: '1428',
        image: 'assets/images/tmb.png'),
    Hotline(
        title: 'ธนาคารทิสโก้',
        phone: '02-633-6000',
        image: 'assets/images/ts.jpg'),
    Hotline(
        title: 'ธนาคารซิตี้แบงค์',
        phone: '1588',
        image: 'assets/images/ct.png'),
    Hotline(
        title: 'ธนาคารอิสลาม',
        phone: '02-204-2766',
        image: 'assets/images/il.png'),
    Hotline(
        title: 'ธนาคารแลนด์แอนด์เฮ้าส์',
        phone: '1327',
        image: 'assets/images/lhb.png'),
    Hotline(
        title: 'ธนาคารซีไอเอ็มบีไทย',
        phone: '02-626-7777',
        image: 'assets/images/cimb.png'),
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
                  'สายด่วน\nธนาคาร',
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
                  'assets/images/bank.png',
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
