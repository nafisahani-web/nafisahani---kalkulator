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
      ),
      home: const KalkulatorPage(),
    );
  }
}

class KalkulatorPage extends StatefulWidget {
  const KalkulatorPage({super.key});

  @override
  State<KalkulatorPage> createState() => _KalkulatorPageState();
}

class _KalkulatorPageState extends State<KalkulatorPage> {
  TextEditingController angka1 = TextEditingController();
  TextEditingController angka2 = TextEditingController();

  String? operasi;
  String hasil = "";

  double tambah(double a, double b) => a + b;
  double kurang(double a, double b) => a - b;
  double kali(double a, double b) => a * b;
  double bagi(double a, double b) => a / b;

  void hitung() {
    double? a = double.tryParse(angka1.text);
    double? b = double.tryParse(angka2.text);

    if (angka1.text.isEmpty || angka2.text.isEmpty) {
      hasil = "Input tidak boleh kosong";
    } else if (a == null || b == null) {
      hasil = "Input harus angka";
    } else if (operasi == null) {
      hasil = "Pilih operasi dulu";
    } else {
      if (operasi == "Tambah") {
        hasil = tambah(a, b).toString();
      } else if (operasi == "Kurang") {
        hasil = kurang(a, b).toString();
      } else if (operasi == "Kali") {
        hasil = kali(a, b).toString();
      } else if (operasi == "Bagi") {
        if (b == 0) {
          hasil = "Tidak bisa bagi 0";
        } else {
          hasil = bagi(a, b).toString();
        }
      }
    }

    setState(() {});
  }

  Color getHasilColor() {
    if (hasil.contains("Tidak") || hasil.contains("Input") || hasil.contains("Pilih")) {
      return Colors.red;
    }
    return Colors.green;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurple.shade50,
      appBar: AppBar(
        title: const Text("Kalkulator Sederhana"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text(
              "Nama: nafisahani",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const Text("NPM: 247006516037"),

            const SizedBox(height: 20),

            TextField(
              controller: angka1,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Angka 1",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),

            const SizedBox(height: 10),

            TextField(
              controller: angka2,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Angka 2",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),

            const SizedBox(height: 15),

            DropdownButton<String>(
              hint: const Text("Pilih Operasi"),
              value: operasi,
              isExpanded: true,
              items: ["Tambah", "Kurang", "Kali", "Bagi"].map((item) {
                return DropdownMenuItem(
                  value: item,
                  child: Text(item),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  operasi = value;
                });
              },
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 12),
              ),
              onPressed: hitung,
              child: const Text(
                "Hitung",
                style: TextStyle(fontSize: 16),
              ),
            ),

            const SizedBox(height: 20),

            Text(
              "Hasil: $hasil",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: getHasilColor(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}