import 'package:flutter/material.dart';

class OperasiPage extends StatefulWidget {
  const OperasiPage({super.key});

  @override
  State<OperasiPage> createState() => _OperasiPageState();
}

class _OperasiPageState extends State<OperasiPage> {

  final _angka1Controller = TextEditingController();
  final _angka2Controller = TextEditingController();

  double _hasil = 0;
  String _operasi = '+';

  void _hitung() {
    if (_angka1Controller.text.isEmpty || _angka2Controller.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Masukkan kedua angka!")),
      );
      return;
    }

    double angka1 = double.parse(_angka1Controller.text);
    double angka2 = double.parse(_angka2Controller.text);

    setState(() {
      if (_operasi == '+') {
        _hasil = angka1 + angka2;
      } else {
        _hasil = angka1 - angka2;
      }
    });
  }

  // FUNGSI RESET
  void _resetForm() {
    setState(() {
      _angka1Controller.clear();
      _angka2Controller.clear();
      _hasil = 0;
      _operasi = '+';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Penjumlahan & Pengurangan"),
        backgroundColor: Colors.brown[700],
        foregroundColor: Colors.white,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            children: [

              Container(
                margin: EdgeInsets.only(bottom: 20),
                child: Row(
                  children: [
                    Container(
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.brown.shade100,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        Icons.calculate,
                        color: Colors.brown[700],
                        size: 30,
                      ),
                    ),
                    SizedBox(width: 15),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Kalkulator Sederhana",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.brown[800],
                          ),
                        ),
                        Text(
                          "Penjumlahan & Pengurangan",
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.brown[500],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              SizedBox(height: 10),
              TextField(
                controller: _angka1Controller,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: "Angka Pertama",
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.looks_one, color: Colors.brown[500],)
                ),
              ),

              SizedBox(height: 20),

              // ANGKA 2
              TextField(
                controller: _angka2Controller,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: "Angka Kedua",
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.looks_two, color: Colors.brown[500],)
                ),
              ),

              SizedBox(height: 25),

              // PILIH OPERASI
              Text(
                "Pilih Operasi",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 15),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [

                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        _operasi = '+';
                      });
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor:
                          _operasi == '+'
                              ? Colors.brown
                              : Colors.grey.shade300,
                      foregroundColor:
                          _operasi == '+'
                              ? Colors.white
                              : Colors.black,
                    ),
                    child: Text("+"),
                  ),

                  SizedBox(width: 20),

                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        _operasi = '-';
                      });
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor:
                          _operasi == '-'
                              ? Colors.brown
                              : Colors.grey.shade300,
                      foregroundColor:
                          _operasi == '-'
                              ? Colors.white
                              : Colors.black,
                    ),
                    child: Text("-"),
                  ),
                ],
              ),

              SizedBox(height: 25),

              Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: ElevatedButton(
                      onPressed: _hitung,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.brown,
                        foregroundColor: Colors.white,
                        minimumSize: Size(double.infinity, 50),
                      ),
                      child: Text(
                        "Hitung",
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                  ),
                  
                  SizedBox(width: 10),
                  
                  Expanded(
                    flex: 1,
                    child: ElevatedButton(
                      onPressed: _resetForm,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.grey.shade400,
                        foregroundColor: Colors.white,
                        minimumSize: Size(double.infinity, 50),
                      ),
                      child: Text(
                        "Reset",
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 25),

              // HASIL
              SizedBox(
                width: double.infinity,
                child: Card(
                  color: Colors.brown.shade100,
                  elevation: 5,
                  child: Padding(
                    padding: EdgeInsets.all(20),
                    child: SingleChildScrollView(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                      
                          Text(
                            "Hasil",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                      
                          SizedBox(height: 10),
                      
                          Text(
                            "$_hasil",
                            style: TextStyle(
                              fontSize: 36,
                              fontWeight: FontWeight.bold,
                              color: Colors.brown,
                            ),
                          ),
                      
                        ],
                      ),
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}