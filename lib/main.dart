import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'โปรแกรมคำนวณพื้นที่',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.purple,
      ),
      home: const MenuPage(),
    );
  }
}

// ============================================================
// ฟังก์ชันและ Widget ที่ใช้ร่วมกัน
// ============================================================

/// แสดงตัวเลขสวย ๆ เช่น 12.0 -> "12", 12.3456 -> "12.35"
String formatNumber(double value) {
  if (value == value.roundToDouble()) return value.toInt().toString();
  return value.toStringAsFixed(2);
}

/// ช่องกรอกตัวเลข (รับเฉพาะตัวเลขและจุดทศนิยม)
class NumberField extends StatelessWidget {
  const NumberField({
    super.key,
    required this.controller,
    required this.label,
    required this.icon,
  });

  final TextEditingController controller;
  final String label;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextField(
        controller: controller,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        inputFormatters: [
          FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*')),
        ],
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),
    );
  }
}

/// การ์ดแสดงผลลัพธ์
class ResultCard extends StatelessWidget {
  const ResultCard({
    super.key,
    required this.detail,
    required this.title,
    required this.value,
  });

  final String detail; // รายละเอียดค่าที่กรอก
  final String title; // หัวข้อผลลัพธ์
  final String value; // ค่าพื้นที่

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Card(
      color: colors.primaryContainer,
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text(
              detail,
              textAlign: TextAlign.center,
              style: TextStyle(color: colors.onPrimaryContainer),
            ),
            const SizedBox(height: 12),
            Text(
              title,
              style: TextStyle(
                fontSize: 16,
                color: colors.onPrimaryContainer,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              '$value ตารางเมตร',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: colors.onPrimaryContainer,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// ปุ่มคำนวณ + ปุ่มล้างค่า
class ActionButtons extends StatelessWidget {
  const ActionButtons({
    super.key,
    required this.onCalculate,
    required this.onClear,
  });

  final VoidCallback onCalculate;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: OutlinedButton.icon(
            onPressed: onClear,
            icon: const Icon(Icons.refresh),
            label: const Text('ล้างค่า'),
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          flex: 2,
          child: FilledButton.icon(
            onPressed: onCalculate,
            icon: const Icon(Icons.calculate),
            label: const Text('คำนวณ'),
            style: FilledButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
          ),
        ),
      ],
    );
  }
}

// ============================================================
// หน้าเมนู (เริ่มต้นที่หน้านี้)
// ============================================================
class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('เมนู'),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _MenuCard(
            icon: Icons.crop_square,
            title: 'คำนวณพื้นที่สี่เหลี่ยม',
            subtitle: 'พื้นที่ = กว้าง × ยาว',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const Calculate1Page()),
              );
            },
          ),
          _MenuCard(
            icon: Icons.change_history,
            title: 'คำนวณพื้นที่สี่เหลี่ยมคางหมู',
            subtitle: 'พื้นที่ = ½ × (หน้า + หลัง) × สูง',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const Calculate2Page()),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _MenuCard extends StatelessWidget {
  const _MenuCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ListTile(
        contentPadding:
        const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        leading: CircleAvatar(
          backgroundColor: colors.primaryContainer,
          foregroundColor: colors.onPrimaryContainer,
          child: Icon(icon),
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}

// ============================================================
// หน้าคำนวณ 1 : พื้นที่สี่เหลี่ยม
// ============================================================
class Calculate1Page extends StatefulWidget {
  const Calculate1Page({super.key});

  @override
  State<Calculate1Page> createState() => _Calculate1PageState();
}

class _Calculate1PageState extends State<Calculate1Page> {
  // พื้นที่ = กว้าง * ยาว

  // ======= ประกาศตัวแปร =======
  final widthController = TextEditingController();
  final lengthController = TextEditingController();

  double area = 0;
  double w = 0;
  double l = 0;
  bool hasResult = false; // แสดงผลลัพธ์หลังกดคำนวณแล้วเท่านั้น

  @override
  void dispose() {
    widthController.dispose();
    lengthController.dispose();
    super.dispose();
  }

  void calculate() {
    FocusScope.of(context).unfocus(); // ปิดคีย์บอร์ด

    w = double.tryParse(widthController.text) ?? 0;
    l = double.tryParse(lengthController.text) ?? 0;

    setState(() {
      // ใส่สูตร แทนค่าตัวแปร
      area = w * l;
      hasResult = true;
    });
  }

  void clear() {
    widthController.clear();
    lengthController.clear();
    setState(() {
      w = 0;
      l = 0;
      area = 0;
      hasResult = false;
    });
  }

  // ======= สร้างหน้าจอ =======
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('คำนวณพื้นที่สี่เหลี่ยม')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            NumberField(
              controller: widthController,
              label: 'กว้าง (เมตร)',
              icon: Icons.swap_horiz,
            ),
            NumberField(
              controller: lengthController,
              label: 'ยาว (เมตร)',
              icon: Icons.swap_vert,
            ),
            const SizedBox(height: 8),
            ActionButtons(onCalculate: calculate, onClear: clear),
            if (hasResult) ...[
              const SizedBox(height: 24),
              ResultCard(
                detail: 'กว้าง ${formatNumber(w)} เมตร  ยาว ${formatNumber(l)} เมตร',
                title: 'พื้นที่สี่เหลี่ยม เท่ากับ',
                value: formatNumber(area),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// ============================================================
// หน้าคำนวณ 2 : พื้นที่สี่เหลี่ยมคางหมู
// ============================================================
class Calculate2Page extends StatefulWidget {
  const Calculate2Page({super.key});

  @override
  State<Calculate2Page> createState() => _Calculate2PageState();
}

class _Calculate2PageState extends State<Calculate2Page> {
  // พื้นที่ = (หน้า + หลัง) / 2 * สูง

  // ======= ประกาศตัวแปร =======
  final frontController = TextEditingController();
  final backController = TextEditingController();
  final heightController = TextEditingController();

  double area = 0;
  double f = 0;
  double b = 0;
  double h = 0;
  bool hasResult = false;

  @override
  void dispose() {
    frontController.dispose();
    backController.dispose();
    heightController.dispose();
    super.dispose();
  }

  void calculate() {
    FocusScope.of(context).unfocus(); // ปิดคีย์บอร์ด

    f = double.tryParse(frontController.text) ?? 0;
    b = double.tryParse(backController.text) ?? 0;
    h = double.tryParse(heightController.text) ?? 0;

    setState(() {
      // ใส่สูตร แทนค่าตัวแปร
      area = (f + b) / 2 * h;
      hasResult = true;
    });
  }

  void clear() {
    frontController.clear();
    backController.clear();
    heightController.clear();
    setState(() {
      f = 0;
      b = 0;
      h = 0;
      area = 0;
      hasResult = false;
    });
  }

  // ======= สร้างหน้าจอ =======
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('คำนวณพื้นที่สี่เหลี่ยมคางหมู')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            NumberField(
              controller: frontController,
              label: 'หน้า (เมตร)',
              icon: Icons.vertical_align_top,
            ),
            NumberField(
              controller: backController,
              label: 'หลัง (เมตร)',
              icon: Icons.vertical_align_bottom,
            ),
            NumberField(
              controller: heightController,
              label: 'สูง (เมตร)',
              icon: Icons.height,
            ),
            const SizedBox(height: 8),
            ActionButtons(onCalculate: calculate, onClear: clear),
            if (hasResult) ...[
              const SizedBox(height: 24),
              ResultCard(
                detail:
                'หน้า ${formatNumber(f)} เมตร  หลัง ${formatNumber(b)} เมตร  สูง ${formatNumber(h)} เมตร',
                title: 'พื้นที่สี่เหลี่ยมคางหมู เท่ากับ',
                value: formatNumber(area),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
