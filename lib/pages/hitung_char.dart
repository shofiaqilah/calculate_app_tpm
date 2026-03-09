import 'package:flutter/material.dart';

class HitungChar extends StatefulWidget {
  const HitungChar({super.key});

  @override
  State<HitungChar> createState() => _HitungCharState();
}

class _HitungCharState extends State<HitungChar> {
  final _textController = TextEditingController();
  int _jumlahKarakter = 0;
  int _jumlahHuruf = 0;
  int _jumlahAngka = 0; 
  int _jumlahSpasi = 0;

  void _hitungKarakter() {
    String inputText = _textController.text;
    setState(() {
      _jumlahKarakter = inputText.length;
      _jumlahHuruf = inputText.replaceAll(RegExp(r'[^a-zA-Z]'), '').length;
      _jumlahAngka = inputText.replaceAll(RegExp(r'[^0-9]'), '').length;
      _jumlahSpasi = inputText.replaceAll(RegExp(r'[^\s]'), '').length;
    });
  }

  void _resetForm() {
    setState(() {
      _textController.clear();
      _jumlahKarakter = 0;
      _jumlahHuruf = 0;
      _jumlahAngka = 0;
      _jumlahSpasi = 0;
    });
  }

  Widget _buildInfoRow(String label, int value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label, 
          style: TextStyle(
            fontSize: 16,
            color: Colors.brown[800],
          ),
        ),
        Text(
          value.toString(), 
          style: TextStyle(
            fontSize: 16, 
            fontWeight: FontWeight.bold,
            color: Colors.brown[700],
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Hitung Karakter",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.brown[700],
        foregroundColor: Colors.white,
        elevation: 2,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Card(
                elevation: 2,
                color: Colors.brown[50],
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: BorderSide(color: Colors.brown.shade200, width: 1),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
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
                          SizedBox(width: 8),
                          Text(
                            "Cara Kerja",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.brown[800],
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 12),
                      Text(
                        "- Masukkan teks pada kolom di bawah",
                        style: TextStyle(
                          fontSize: 14, 
                          color: Colors.brown[700],
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        "- Tekan tombol 'Hitung' untuk melihat hasil",
                        style: TextStyle(
                          fontSize: 14, 
                          color: Colors.brown[700],
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        "- Hasil akan menampilkan jumlah karakter, huruf, angka, dan spasi",
                        style: TextStyle(
                          fontSize: 14, 
                          color: Colors.brown[700],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              SizedBox(height: 20),

              // INPUT TEKS
              Card(
                elevation: 2,
                color: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: BorderSide(color: Colors.brown.shade200, width: 1),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "MASUKKAN TEKS",
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: Colors.brown[600],
                          letterSpacing: 1,
                        ),
                      ),
                      SizedBox(height: 8),
                      TextField(
                        controller: _textController,
                        maxLines: 4,
                        decoration: InputDecoration(
                          hintText: "Ketik teks disini",
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(
                              color: Colors.brown.shade700, 
                              width: 2,
                            ),
                          ),
                          prefixIcon: Icon(
                            Icons.text_fields,
                            color: Colors.brown[500],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              SizedBox(height: 20),

              // ROW BUTTON HITUNG DAN RESET
              Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: ElevatedButton(
                      onPressed: _hitungKarakter,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.brown[500],
                        foregroundColor: Colors.white,
                        minimumSize: const Size(double.infinity, 50),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: const Text(
                        'Hitung', 
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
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
                        minimumSize: const Size(double.infinity, 50),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: const Text(
                        'Reset',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 20),

              Card(
                elevation: 3,
                color: Colors.brown[50],
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.calculate,
                            color: Colors.brown[700],
                            size: 24,
                          ),
                          SizedBox(width: 8),
                          Text(
                            "Hasil Perhitungan",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.brown[800],
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 15),
                      _buildInfoRow('Total Karakter', _jumlahKarakter),
                      Divider(color: Colors.brown[300], height: 20),
                      _buildInfoRow('Jumlah Huruf', _jumlahHuruf),
                      Divider(color: Colors.brown[300], height: 20),
                      _buildInfoRow('Jumlah Angka', _jumlahAngka),
                      Divider(color: Colors.brown[300], height: 20),
                      _buildInfoRow('Jumlah Spasi', _jumlahSpasi),
                    ],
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