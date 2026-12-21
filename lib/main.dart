
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        scaffoldBackgroundColor: const Color(0xFFF8F7FC),
      ),
      home: const MenuPage(),
    );
  }
}

// หน้าเมนู
class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('เมนูหลัก'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(25),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.calculate,
                size: 75,
                color: Colors.deepPurple,
              ),
              const SizedBox(height: 20),
              const Text(
                'โปรแกรมคำนวณปริมาตร',
                style: TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'คำนวณปริมาตรทรงสี่เหลี่ยม',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                        const Calculate1Page(),
                      ),
                    );
                  },
                  child: const Text(
                    'เริ่มคำนวณ',
                    style: TextStyle(fontSize: 17),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// หน้าคำนวณปริมาตร
class Calculate1Page extends StatefulWidget {
  const Calculate1Page({super.key});

  @override
  State<Calculate1Page> createState() =>
      _Calculate1PageState();
}

class _Calculate1PageState extends State<Calculate1Page> {
  final widthController = TextEditingController();
  final lengthController = TextEditingController();
  final heightController = TextEditingController();

  double volume = 0;
  double w = 0;
  double l = 0;
  double h = 0;

  // ฟังก์ชันคำนวณ
  void calculate() {
    w = double.tryParse(widthController.text) ?? 0;
    l = double.tryParse(lengthController.text) ?? 0;
    h = double.tryParse(heightController.text) ?? 0;

    setState(() {
      volume = w * l * h;
    });

    FocusScope.of(context).unfocus();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('คำนวณปริมาตร'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // หัวข้อ
            const Text(
              'คำนวณปริมาตรทรงสี่เหลี่ยม',
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              'กรอกขนาดของทรงสี่เหลี่ยมเพื่อคำนวณปริมาตร',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 25),

            // ช่องกรอกความกว้าง
            buildTextField(
              'ความกว้าง (เมตร)',
              Icons.width_full,
              widthController,
            ),

            const SizedBox(height: 15),

            // ช่องกรอกความยาว
            buildTextField(
              'ความยาว (เมตร)',
              Icons.straighten,
              lengthController,
            ),

            const SizedBox(height: 15),

            // ช่องกรอกความสูง
            buildTextField(
              'ความสูง (เมตร)',
              Icons.height,
              heightController,
            ),

            const SizedBox(height: 25),

            // ปุ่มคำนวณ
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                onPressed: calculate,
                icon: const Icon(Icons.calculate),
                label: const Text(
                  'คำนวณ',
                  style: TextStyle(fontSize: 17),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 25),

            // กล่องแสดงผลลัพธ์
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: Colors.deepPurple.shade100,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'ผลลัพธ์',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.deepPurple,
                    ),
                  ),

                  const Divider(),

                  Text(
                    'กว้าง $w เมตร',
                    style: const TextStyle(fontSize: 15),
                  ),

                  Text(
                    'ยาว $l เมตร',
                    style: const TextStyle(fontSize: 15),
                  ),

                  Text(
                    'สูง $h เมตร',
                    style: const TextStyle(fontSize: 15),
                  ),

                  const SizedBox(height: 15),

                  Text(
                    'ปริมาตร = ${volume.toStringAsFixed(2)} ลูกบาศก์เมตร',
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: Colors.deepPurple,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // สูตรคำนวณ
            Center(
              child: Text(
                'สูตร : กว้าง × ยาว × สูง',
                style: TextStyle(
                  color: Colors.grey.shade600,
                  fontSize: 14,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // สร้างช่องกรอกข้อมูล
  Widget buildTextField(
      String label,
      IconData icon,
      TextEditingController controller,
      ) {
    return TextField(
      controller: controller,
      keyboardType: const TextInputType.numberWithOptions(
        decimal: true,
      ),
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(
          icon,
          color: Colors.deepPurple,
        ),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(
            color: Colors.deepPurple.shade100,
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    widthController.dispose();
    lengthController.dispose();
    heightController.dispose();
    super.dispose();
  }
}
