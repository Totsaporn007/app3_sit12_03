// ============================================================
// แอปคำนวณพื้นที่ (Flutter)
// มี 3 หน้า: หน้าเมนู -> หน้าคำนวณสี่เหลี่ยม / หน้าคำนวณวงกลม
// ============================================================

// นำเข้าไลบรารี Material ของ Flutter (ปุ่ม, ช่องกรอก, AppBar ฯลฯ อยู่ในนี้)
import 'package:flutter/material.dart';

// จุดเริ่มต้นของโปรแกรม: เมื่อเปิดแอปจะรันฟังก์ชัน main() ก่อนเสมอ
void main() {
  // runApp สั่งให้แสดงวิดเจ็ตแรกของแอป คือ MyApp
  runApp(const MyApp());
}

// ------------------------------------------------------------
// MyApp: วิดเจ็ตราก (root) ของแอป
// StatelessWidget = วิดเจ็ตที่ไม่มีค่าเปลี่ยนแปลงระหว่างใช้งาน
// ------------------------------------------------------------
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    // MaterialApp ตั้งค่าพื้นฐานของแอปแนว Material Design
    return MaterialApp(
      // ตกแต่งเพิ่ม: ธีมสีชมพูทั้งแอป
      // ซ่อนป้าย DEBUG มุมขวาบน
      debugShowCheckedModeBanner: false,
      // theme = กำหนดสีและสไตล์กลางของทั้งแอป ไม่ต้องตั้งทีละหน้า
      theme: ThemeData(
        useMaterial3: true, // ใช้ดีไซน์ Material 3 (ทันสมัยกว่า)
        colorSchemeSeed:
            Colors.pink, // สีหลัก Flutter จะสร้างโทนสีที่เข้ากันให้เอง
        scaffoldBackgroundColor: const Color(
          0xFFFFF5F8,
        ), // สีพื้นหลังทุกหน้า (ชมพูอ่อน)
        // สไตล์ของแถบหัวข้อด้านบนทุกหน้า
        appBarTheme: const AppBarTheme(
          centerTitle: true, // จัดชื่อไว้กลาง
          backgroundColor: Colors.pink, // สีพื้นแถบหัวข้อ
          foregroundColor: Colors.white, // สีตัวอักษร/ไอคอนบนแถบ
        ),
      ),
      // home = หน้าแรกที่แสดงเมื่อเปิดแอป
      home: const MenuPage(),
    );
  }
}

// หน้าเมนู (เริ่มต้นที่หน้านี้)
// ------------------------------------------------------------
// MenuPage: หน้าเมนูหลัก มีปุ่มให้เลือกไปหน้าคำนวณ
// ------------------------------------------------------------
class MenuPage extends StatelessWidget {
  const MenuPage({super.key});
  @override
  Widget build(BuildContext context) {
    // Scaffold = โครงหน้าจอ (มี appBar ด้านบน และ body เป็นเนื้อหา)
    return Scaffold(
      appBar: AppBar(title: const Text('เมนู')),
      // ตกแต่งเพิ่ม: Padding + Center + stretch ให้ปุ่มกว้างเต็ม
      // Padding = เว้นระยะรอบเนื้อหา ไม่ให้ชิดขอบจอ
      body: Padding(
        padding: const EdgeInsets.all(24),
        // Center = จัดเนื้อหาไว้กลางจอ
        child: Center(
          // Column = เรียงวิดเจ็ตลูกจากบนลงล่าง
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center, // จัดกลางในแนวตั้ง
            crossAxisAlignment:
                CrossAxisAlignment.stretch, // ยืดลูกให้กว้างเต็มแนวนอน
            children: [
              // ---- ปุ่มที่ 1: ไปหน้าคำนวณสี่เหลี่ยม ----
              ElevatedButton(
                // ตกแต่งเพิ่ม: สไตล์ปุ่ม
                // styleFrom = กำหนดหน้าตาของปุ่ม
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.pink, // สีพื้นปุ่ม
                  foregroundColor: Colors.white, // สีตัวอักษรบนปุ่ม
                  padding: const EdgeInsets.symmetric(
                    vertical: 20,
                  ), // ความสูงภายในปุ่ม
                  textStyle: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                  // shape = รูปทรงปุ่ม ที่นี่ทำมุมโค้งมน 16
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 4, // ความสูงของเงาใต้ปุ่ม
                ),
                // onPressed = สิ่งที่จะทำเมื่อกดปุ่ม
                onPressed: () {
                  // Navigator.push = เปิดหน้าใหม่ซ้อนทับหน้าปัจจุบัน
                  // (กดปุ่มย้อนกลับ แล้วจะกลับมาหน้าเมนู)
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Calculate1Page()),
                  );
                },
                // child = ข้อความที่อยู่บนปุ่ม
                child: Text("คำนวณพื้นที่สี่เหลี่ยม"),
              ),
              // ตกแต่งเพิ่ม: ระยะห่างระหว่างปุ่ม
              // SizedBox = กล่องว่างสำหรับเว้นระยะ
              const SizedBox(height: 20),
              // ---- ปุ่มที่ 2: ไปหน้าคำนวณวงกลม ----
              ElevatedButton(
                // ตกแต่งเพิ่ม: สไตล์ปุ่ม (ใช้ชมพูเข้มกว่าเล็กน้อยให้ต่างจากปุ่มแรก)
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.pinkAccent,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  textStyle: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 4,
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Calculate2Page()),
                  );
                },
                child: Text("คำนวณพื้นที่วงกลม"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// หน้าคํานวณ 1
// ------------------------------------------------------------
// Calculate1Page: หน้าคำนวณพื้นที่สี่เหลี่ยม
// เป็น StatefulWidget เพราะค่าบนหน้าจอ (ผลลัพธ์) เปลี่ยนได้
// ตัวหน้าจอ (Calculate1Page) กับข้อมูล (_Calculate1PageState) จึงแยกเป็น 2 คลาส
// ------------------------------------------------------------
class Calculate1Page extends StatefulWidget {
  const Calculate1Page({super.key});
  @override
  State<Calculate1Page> createState() => _Calculate1PageState();
}

class _Calculate1PageState extends State<Calculate1Page> {
  // 4 เหลี่ยม = กว้าง x ยาว
  //output = input x input

  //======= ประกาศตัวแปรคำนวณ ========
  // TextEditingController = ตัวควบคุมช่องกรอก ใช้ดึงข้อความที่ผู้ใช้พิมพ์
  final widthController = TextEditingController();
  final lengthController = TextEditingController();

  double area = 0; // พื้นที่ (ผลลัพธ์)
  double w = 0; // ความกว้างที่แปลงเป็นตัวเลขแล้ว
  double l = 0; // ความยาวที่แปลงเป็นตัวเลขแล้ว

  // ฟังก์ชันคำนวณ: ถูกเรียกเมื่อกดปุ่ม "คำนวณ"
  void calculate() {
    // double.tryParse แปลงข้อความเป็นตัวเลข
    // ถ้าแปลงไม่ได้ (เช่น ช่องว่าง) จะได้ null แล้ว ?? 0 จะใช้ 0 แทน
    w = double.tryParse(widthController.text) ?? 0;
    l = double.tryParse(lengthController.text) ?? 0;

    // setState = บอก Flutter ว่าค่าเปลี่ยนแล้ว ให้วาดหน้าจอใหม่
    setState(() {
      //ใส่สูตร แทนค่าตัวแปร
      area = w * l;
    });
  }

  //======= สร้างหน้าจอ ===========
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('คํานวณพื้นที่สี่เหลี่ยม')),
      // ตกแต่งเพิ่ม: เลื่อนได้ กันแป้นพิมพ์บังจน overflow
      // SingleChildScrollView = ทำให้เนื้อหาเลื่อนขึ้นลงได้
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // ตกแต่งเพิ่ม: กล่องแสดงผลลัพธ์
              // Container = กล่องที่ใส่สี ขอบ เงา และระยะห่างได้
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white, // สีพื้นกล่อง
                  borderRadius: BorderRadius.circular(20), // มุมโค้ง
                  // boxShadow = เงาใต้กล่อง ให้ดูลอยขึ้น
                  boxShadow: [
                    BoxShadow(
                      color: Colors.pink.withOpacity(0.15), // สีเงา (ชมพูจาง)
                      blurRadius: 12, // ความฟุ้งของเงา
                      offset: const Offset(0, 4), // เลื่อนเงาลงล่าง 4
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    // แสดงค่ากว้างและยาวที่ใช้คำนวณ
                    // $w และ $l คือการแทรกค่าตัวแปรลงในข้อความ
                    Text(
                      "กว้าง $w เมตร ยาว $l เมตร",
                      style: const TextStyle(fontSize: 16, color: Colors.grey),
                    ),
                    const SizedBox(height: 8),
                    // แสดงผลลัพธ์พื้นที่ (ตัวใหญ่ หนา สีชมพู)
                    Text(
                      "พื้นที่สี่เหลี่ยมเท่ากับ $area ตารางเมตร",
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.pink,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 28),
              // ---- ช่องกรอก "กว้าง" ----
              TextField(
                controller: widthController, // เชื่อมกับตัวควบคุมด้านบน
                decoration: InputDecoration(
                  label: Text("กว้าง"), // ป้ายชื่อของช่อง

                  icon: Icon(Icons.looks_one), // ไอคอนหน้าช่อง
                  iconColor: Colors.pinkAccent, // สีของไอคอน
                  // ตกแต่งเพิ่ม
                  border: const OutlineInputBorder(), // กรอบสี่เหลี่ยมรอบช่อง
                  filled: true, // เปิดให้ระบายสีพื้นช่อง
                  fillColor: Colors.white, // สีพื้นช่องกรอก
                ),
              ),
              const SizedBox(height: 16),
              // ---- ช่องกรอก "ยาว" ----
              TextField(
                controller: lengthController,
                decoration: InputDecoration(
                  label: Text("ยาว"),
                  icon: Icon(Icons.looks_two),
                  iconColor: Colors.pinkAccent,
                  // ตกแต่งเพิ่ม
                  border: const OutlineInputBorder(),
                  filled: true,
                  fillColor: Colors.white,
                ),
              ),
              const SizedBox(height: 24),
              // ---- ปุ่มคำนวณ ----
              ElevatedButton(
                // ตกแต่งเพิ่ม: สไตล์ปุ่ม
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.pink,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  textStyle: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                onPressed: calculate, // กดแล้วเรียกฟังก์ชัน calculate ด้านบน
                child: Text("คำนวณ"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ------------------------------------------------------------
// Calculate2Page: หน้าคำนวณพื้นที่วงกลม
// โครงสร้างเหมือนหน้าสี่เหลี่ยม แต่รับแค่ค่ารัศมี (r)
// สูตร: พื้นที่วงกลม = π x r x r
// ------------------------------------------------------------
class Calculate2Page extends StatefulWidget {
  const Calculate2Page({super.key});
  @override
  State<Calculate2Page> createState() => _Calculate2PageState();
}

class _Calculate2PageState extends State<Calculate2Page> {
  //======= ประกาศตัวแปรคำนวณ ========
  // ตัวควบคุมช่องกรอกรัศมี
  final radiusController = TextEditingController();

  double area = 0; // พื้นที่วงกลม (ผลลัพธ์)
  double r = 0; // รัศมีที่แปลงเป็นตัวเลขแล้ว
  double p = 3.14; // ค่า π (ใช้ 3.14 แบบประมาณ)

  // ฟังก์ชันคำนวณ: ถูกเรียกเมื่อกดปุ่ม "คำนวณ"
  void calculate() {
    // แปลงข้อความเป็นตัวเลข ถ้าแปลงไม่ได้ใช้ 0
    r = double.tryParse(radiusController.text) ?? 0;

    // setState = สั่งให้วาดหน้าจอใหม่ด้วยค่าล่าสุด
    setState(() {
      //ใส่สูตร แทนค่าตัวแปร
      area = p * (r * r);
    });
  }

  //======= สร้างหน้าจอ ===========
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('คํานวณพื้นที่วงกลม')),
      // ตกแต่งเพิ่ม: เลื่อนได้ กันแป้นพิมพ์บังจน overflow
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // ตกแต่งเพิ่ม: กล่องแสดงผลลัพธ์ (สไตล์เดียวกับหน้าสี่เหลี่ยม)
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.pink.withOpacity(0.15),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    // แสดงค่า π และรัศมีที่ใช้คำนวณ
                    Text(
                      "ค่า π = $p ค่ารัศมี(r) $r เมตร",
                      style: const TextStyle(fontSize: 16, color: Colors.grey),
                    ),
                    const SizedBox(height: 8),
                    // แสดงผลลัพธ์พื้นที่วงกลม
                    Text(
                      "พื้นที่วงกลมเท่ากับ $area ตารางเมตร",
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.pink,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 28),
              // ---- ช่องกรอก "รัศมี" ----
              TextField(
                controller: radiusController,
                decoration: InputDecoration(
                  label: Text("รัศมี(r)"),
                  icon: Icon(Icons.looks_one),
                  iconColor: Colors.pinkAccent,
                  // ตกแต่งเพิ่ม
                  border: const OutlineInputBorder(),
                  filled: true,
                  fillColor: Colors.white,
                ),
              ),
              const SizedBox(height: 24),
              // ---- ปุ่มคำนวณ ----
              ElevatedButton(
                // ตกแต่งเพิ่ม: สไตล์ปุ่ม
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.pink,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  textStyle: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                onPressed: calculate,
                child: Text("คำนวณ"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
