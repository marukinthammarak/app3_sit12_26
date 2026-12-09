
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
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
      appBar: AppBar(title: const Text('เมนู')),
      body: Column(
        children: [
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const Calculate1Page(),
                ),
              );
            },
            child: const Text("คำนวณปริมาตรทรงสี่เหลี่ยม"),
          ),
        ],
      ),
    );
  }
}

// หน้าคำนวณปริมาตร
class Calculate1Page extends StatefulWidget {
  const Calculate1Page({super.key});

  @override
  State<Calculate1Page> createState() => _Calculate1PageState();
}

class _Calculate1PageState extends State<Calculate1Page> {

  // ประกาศตัวแปรรับค่า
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
      // สูตรปริมาตร = กว้าง * ยาว * สูง
      volume = w * l * h;
    });
  }

  // สร้างหน้าจอ
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('คำนวณปริมาตรทรงสี่เหลี่ยม'),
      ),
      body: Column(
        children: [
          Text("กว้าง $w เมตร ยาว $l เมตร สูง $h เมตร"),

          Text(
            "ปริมาตรทรงสี่เหลี่ยม เท่ากับ $volume ลูกบาศก์เมตร",
          ),

          TextField(
            controller: widthController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: "กว้าง (เมตร)",
              icon: Icon(Icons.looks_one_outlined),
              iconColor: Colors.purple,
            ),
          ),

          TextField(
            controller: lengthController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: "ยาว (เมตร)",
              icon: Icon(Icons.looks_two_outlined),
              iconColor: Colors.purple,
            ),
          ),

          TextField(
            controller: heightController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: "สูง (เมตร)",
              icon: Icon(Icons.looks_3_outlined),
              iconColor: Colors.purple,
            ),
          ),

          ElevatedButton(
            onPressed: calculate,
            child: const Text("คำนวณ"),
          ),
        ],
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
