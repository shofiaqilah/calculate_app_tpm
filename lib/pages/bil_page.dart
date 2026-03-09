import 'package:flutter/material.dart';

class BilPage extends StatefulWidget {
  const BilPage({super.key});

  @override
  State<BilPage> createState() => _BilPageState();
}

class _BilPageState extends State<BilPage> {
  final _bilController = TextEditingController();
  String _hasil = '';

  bool _isPrima(int n) {
    if (n <= 1) return false;
    for (int i = 2; i <= n / 2; i++) {
      if (n % i == 0) return false;
    }
    return true;
  }

  void _cekBilangan() {
    final input = _bilController.text;
    if (input.isEmpty) {
      setState(() {
        _hasil = 'Silakan masukkan sebuah bilangan.';
      });
      return;
    }

    final bilangan = int.tryParse(input);
    if (bilangan == null) {
      setState(() {
        _hasil = 'Input tidak valid. Harap masukkan angka.';
      });
      return;
    }

    String jenisBilangan = bilangan % 2 == 0 ? 'Genap' : 'Ganjil';
    String primaStatus = _isPrima(bilangan) ? 'Prima' : 'Bukan Prima';

    setState(() {
      _hasil = '$bilangan adalah bilangan $jenisBilangan dan $primaStatus.';
    });
  }

  void _resetForm(){
    setState(() {
      _bilController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Bilangan Ganjil, Genap & Prima"),
        backgroundColor: Colors.brown[700],
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Card(
                elevation: 2,
                color: Colors.brown.shade50,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.info_outline, color: Colors.brown[700], size: 20),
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
                        "- Masukkan bilangan bulat positif",
                        style: TextStyle(fontSize: 14, color: Colors.brown[700]),
                      ),
                      SizedBox(height: 4),
                      Text(
                        "- Akan dicek ganjil/genap dan prima/bukan prima",
                        style: TextStyle(fontSize: 14, color: Colors.brown[700]),
                      ),
                    ],
                  ),
                ),
              ),
          
              SizedBox(height: 20),
              Text(
                "Masukkan bilangan yang ingin anda cek: ",
                style: TextStyle(fontSize: 16),
              ),
              SizedBox(height: 20),
          
              TextField(
                controller: _bilController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'Masukkan Bilangan',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.pin, color: Colors.brown[500])
                ),
              ),
              SizedBox(height: 20),
              Row( children: [  
                Expanded( flex: 2, child: ElevatedButton( onPressed: _cekBilangan, style: ElevatedButton.styleFrom( backgroundColor: Colors.brown[500], foregroundColor: Colors.white, minimumSize: Size(double.infinity, 50), shape: RoundedRectangleBorder( borderRadius: BorderRadius.circular(10), ), ), child: Text('Cek Bilangan'), ), ), SizedBox(width: 10),
                Expanded( flex: 1, child: ElevatedButton( onPressed: _resetForm, style: ElevatedButton.styleFrom( backgroundColor: Colors.grey.shade400, foregroundColor: Colors.white, minimumSize: Size(double.infinity, 50), shape: RoundedRectangleBorder( borderRadius: BorderRadius.circular(10), ), ), child: Text('Reset'), ), ), ], ), SizedBox(height: 25),
          
              Card(
                color: Colors.brown[100],
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      Text(
                        "Hasil:",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 10),
                      Text(
                        _hasil.isEmpty ? '-' : _hasil,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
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
