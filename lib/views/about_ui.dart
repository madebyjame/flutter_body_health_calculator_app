import 'package:material_ui/material_ui.dart';

class AboutUi extends StatelessWidget {
  const AboutUi({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 250, 243, 240),
      body: Stack(
        children: [
          // ชั้นที่ 1 มีข้อความ รูป ชื่อ อยู่กึ่งกลางหน้าจอ
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Body Health Calculator',
                  style: TextStyle(
                    color: Colors.deepOrange,
                    fontWeight: FontWeight.bold,
                    fontSize: MediaQuery.of(context).size.height * 0.03,
                  ),
                ),
                SizedBox(
                  height: 30,
                ),
                Image.asset(
                  'assets/images/logo.png',
                  width: MediaQuery.of(context).size.width * 0.22,
                  height: MediaQuery.of(context).size.width * 0.22,
                  fit: BoxFit.cover,
                ),
                SizedBox(
                  height: 30,
                ),
                Text(
                  'คำนวณหาค่าดัชนีมวลกาย (BMI)',
                  style: TextStyle(
                    color: Colors.deepOrange,
                    fontWeight: FontWeight.bold,
                    fontSize: MediaQuery.of(context).size.height * 0.017,
                  ),
                ),
                Text(
                  'คำนวณหาแคลอรี่ที่ร่างการต้องการ (BMR)',
                  style: TextStyle(
                    color: Colors.deepOrange,
                    fontWeight: FontWeight.bold,
                    fontSize: MediaQuery.of(context).size.height * 0.017,
                  ),
                ),
              ],
            ),
          ),
          // ชั้นที่ 2 มีรูปโลโก้ ม. และ copy right อยู่ด้านล่างหน้าจอ
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Image.network(
                  'https://upload.wikimedia.org/wikipedia/commons/4/47/Logosau-02.png',
                  width: MediaQuery.of(context).size.width * 0.15,
                  height: MediaQuery.of(context).size.width * 0.15,
                  fit: BoxFit.cover,
                ),
                Text(
                  '© 2026 SAU All right reserved',
                  style: TextStyle(
                    color: const Color.fromARGB(255, 109, 109, 109),
                    fontSize: MediaQuery.of(context).size.height * 0.014,
                  ),
                ),
                Text(
                  'Created by SAU Software Dev Team',
                  style: TextStyle(
                    color: const Color.fromARGB(255, 109, 109, 109),
                    fontSize: MediaQuery.of(context).size.height * 0.014,
                  ),
                ),
                SizedBox(
                  height: 20,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
