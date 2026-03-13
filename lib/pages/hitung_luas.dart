import 'package:flutter/material.dart';
import 'dart:math';

class HitungLuas extends StatefulWidget {
  const HitungLuas({super.key});

  @override
  State<HitungLuas> createState() => _HitungLuasState();
}

class _HitungLuasState extends State<HitungLuas> {
  String selectedShape = "Segitiga";

  TextEditingController a = TextEditingController();
  TextEditingController b = TextEditingController();
  TextEditingController c = TextEditingController();

  double luas = 0;
  double volume = 0;

  void hitung() {
    double x = double.tryParse(a.text) ?? 0;
    double y = double.tryParse(b.text) ?? 0;
    double z = double.tryParse(c.text) ?? 0;

    if (selectedShape == "Segitiga") {
      luas = (0.5 * x * y) + (x * z);
      volume = 1 / 3 * 0.5 * x * y * z;
    }

    if (selectedShape == "Segiempat") {
      double s = sqrt((x / 2) * (x / 2) + z * z);
      luas = (x * y) + (2 * x * s) + (2 * y * s);
      volume = 1 / 3 * x * y * z;
    }

    if (selectedShape == "Kerucut") {
      double s = sqrt(x * x + z * z);
      luas = (3.14 * x * x) + (3.14 * x * s);
      volume = 1 / 3 * 3.14 * x * x * z;
    }

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Luas & Volume Bangun"),
        backgroundColor: Colors.brown[700],
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Card(
                elevation: 2,
                color: Colors.brown[50],
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: BorderSide(color: Colors.brown.shade200, width: 1)
                ),
                child: Padding(padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.info_outline,
                          color: Colors.brown[700],
                          size: 20,
                        ),
                        SizedBox(width: 0),
                        Text(
                          "Cara Kerja",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.brown[800],
                            )
                          )
                        ],
                      ),
                      SizedBox(height: 12),
                      Text(
                        "- Pilih jenis bangun ruang (segitiga/segiempat/kerucut)",
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.brown[700],
                        ),
                      ),
                      SizedBox(height: 12),
                      Text(
                        "- Masukkan ukuran yang diminta",
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.brown[700]
                        ),
                      ),
                      SizedBox(height: 12),
                      Text(
                        "- Tekan hitung untuk melihat hasil",
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.brown[700]
                        ),
                      )
                    ],
                  ),
                ),
              ),
              DropdownButton<String>(
                value: selectedShape,
                items: const [
                  DropdownMenuItem(value: "Segitiga", child: Text("Segitiga")),
                  DropdownMenuItem(value: "Segiempat", child: Text("Segiempat")),
                  DropdownMenuItem(value: "Kerucut", child: Text("Kerucut")),
                ],
                onChanged: (value) {
                  setState(() {
                    selectedShape = value!;
                  });
                },
              ),
              TextField(
                controller: a,
                decoration: const InputDecoration(
                  labelText: "Alas/lebar/jari-jari",
                ),
                keyboardType: TextInputType.number,
              ),
              TextField(
                controller: b,
                decoration: const InputDecoration(
                  labelText: "Tinggi/panjang",
                  hintText: 'Kerucut tidak perlu mengisi ini',
                ),
                keyboardType: TextInputType.number,
              ),
              TextField(
                controller: c,
                decoration: const InputDecoration(labelText: "Tinggi Piramid"),
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: hitung,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.brown[400],
                ), 
                child: const Text(
                  "Hitung",
                  style: TextStyle(color: Colors.white),),),
              const SizedBox(height: 20),
              Text("Hasil:", style: const TextStyle(fontSize: 22)),
              Text("Volume: $volume", style: const TextStyle(fontSize: 15)),
              Text("Luas Permukaan: $luas", style: const TextStyle(fontSize: 15)),
            ],
          ),
        ),
      ),
    );
  }
}
