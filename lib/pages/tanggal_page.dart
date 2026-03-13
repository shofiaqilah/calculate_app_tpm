import 'package:flutter/material.dart';

class TanggalPage extends StatefulWidget {
  const TanggalPage({super.key});

  @override
  State<TanggalPage> createState() => _TanggalPageState();
}

class _TanggalPageState extends State<TanggalPage> {
  bool _validateTanggal(int tgl, int bln, int thn) {
    DateTime date = DateTime(thn, bln, tgl);

    if (date.day != tgl || date.month != bln || date.year != thn) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(
        content: Text("Tanggal tidak valid"),
        backgroundColor: Colors.red,));
      return false;
    }
    return true;
  }

  List<String> hari = [
    "Senin",
    "Selasa",
    "Rabu",
    "Kamis",
    "Jumat",
    "Sabtu",
    "Minggu",
  ];

  List<String> pasaran = ["Legi", "Pahing", "Pon", "Wage", "Kliwon"];

  List<String> namaBulanHijriah = [
    "Muharram",
    "Safar",
    "Rabiul Awal",
    "Rabiul Akhir",
    "Jumadil Awal",
    "Jumadil Akhir",
    "Rajab",
    "Syaban",
    "Ramadhan",
    "Syawal",
    "Dzulqaidah",
    "Dzulhijjah",
  ];

  final TextEditingController _tanggalController = TextEditingController();
  final TextEditingController _bulanController = TextEditingController();
  final TextEditingController _tahunController = TextEditingController();

  String getHari(int weekday) {
    switch (weekday) {
      case 1:
        return "Senin";
      case 2:
        return "Selasa";
      case 3:
        return "Rabu";
      case 4:
        return "Kamis";
      case 5:
        return "Jumat";
      case 6:
        return "Sabtu";
      case 7:
        return "Minggu";
      default:
        return "";
    }
  }

  String hasil = "";
  String hasilUmur = "";
  String hasilHijriah = "";

  void _hitungHari() {
    int tgl = int.parse(_tanggalController.text);
    int bln = int.parse(_bulanController.text);
    int thn = int.parse(_tahunController.text);

    if (!_validateTanggal(tgl, bln, thn)) return;

    DateTime input = DateTime(thn, bln, tgl);

    DateTime referensi = DateTime(1900, 1, 1); // Senin Legi

    int selisih = input.difference(referensi).inDays;

    String hariMasehi = hari[input.weekday - 1];
    String pasaranJawa = pasaran[selisih % 5];

    setState(() {
      hasil = "$hariMasehi $pasaranJawa";
    });
  }

  void _hitungUmur() {
    int tgl = int.parse(_tanggalController.text);
    int bln = int.parse(_bulanController.text);
    int thn = int.parse(_tahunController.text);

    if (!_validateTanggal(tgl, bln, thn)) return;

    DateTime lahir = DateTime(thn, bln, tgl);
    DateTime sekarang = DateTime.now();

    int tahun = sekarang.year - lahir.year;
    int bulan = sekarang.month - lahir.month;
    int hari = sekarang.day - lahir.day;
    int jam = sekarang.hour - lahir.hour;
    int menit = sekarang.minute - lahir.minute;

    if (menit < 0) {
      menit += 60;
      jam--;
    }

    if (jam < 0) {
      jam += 24;
      hari--;
    }

    if (hari < 0) {
      hari += 30;
      bulan--;
    }

    if (bulan < 0) {
      bulan += 12;
      tahun--;
    }

    setState(() {
      hasilUmur = "$tahun tahun $bulan bulan $hari hari $jam jam $menit menit";
    });
  }

  void _tanggalHijriah() {
    int tgl = int.parse(_tanggalController.text);
    int bln = int.parse(_bulanController.text);
    int thn = int.parse(_tahunController.text);

    if (!_validateTanggal(tgl, bln, thn)) return;
    
    int jd =
        ((1461 * (thn + 4800 + ((bln - 14) ~/ 12))) ~/ 4) +
        ((367 * (bln - 2 - 12 * ((bln - 14) ~/ 12))) ~/ 12) -
        ((3 * ((thn + 4900 + ((bln - 14) ~/ 12)) ~/ 100)) ~/ 4) +
        tgl -
        32075;

    int l = jd - 1948440 + 10632;
    int n = ((l - 1) ~/ 10631);
    l = l - 10631 * n + 354;

    int j =
        (((10985 - l) ~/ 5316) * ((50 * l) ~/ 17719) +
        (l ~/ 5670) * ((43 * l) ~/ 15238));

    l =
        l -
        ((30 - j) ~/ 15) * ((17719 * j) ~/ 50) -
        (j ~/ 16) * ((15238 * j) ~/ 43) +
        29;

    int blnH = (24 * l) ~/ 709;
    int tglH = l - (709 * blnH) ~/ 24;
    int thnH = 30 * n + j - 30;

    setState(() {
      hasilHijriah = "$tglH ${namaBulanHijriah[blnH - 1]} $thnH H";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.brown.shade50,
      appBar: AppBar(
        title: const Text("Penanggalan"),
        backgroundColor: Colors.brown,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Masukkan Tanggal Lahir",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.brown,
                ),
              ),

              SizedBox(height: 15),

              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _tanggalController,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        labelText: "Tanggal",
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),

                  SizedBox(width: 10),

                  Expanded(
                    child: TextField(
                      controller: _bulanController,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        labelText: "Bulan",
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),

                  SizedBox(width: 10),

                  Expanded(
                    child: TextField(
                      controller: _tahunController,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        labelText: "Tahun",
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 25),

              ElevatedButton(
                onPressed: _hitungHari,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.brown,
                  foregroundColor: Colors.white,
                  minimumSize: Size(double.infinity, 50),
                ),
                child: Text("Tentukan Nama Hari"),
              ),

              SizedBox(height: 15),

              Card(
                color: Colors.brown.shade100,
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Center(
                    child: Text(
                      hasil,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.brown,
                      ),
                    ),
                  ),
                ),
              ),

              SizedBox(height: 20),

              ElevatedButton(
                onPressed: _hitungUmur,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.brown,
                  foregroundColor: Colors.white,
                  minimumSize: Size(double.infinity, 50),
                ),
                child: Text("Tentukan Umur"),
              ),

              SizedBox(height: 15),

              Card(
                color: Colors.brown.shade100,
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Center(
                    child: Text(
                      hasilUmur,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.brown,
                      ),
                    ),
                  ),
                ),
              ),

              SizedBox(height: 20),

              ElevatedButton(
                onPressed: _tanggalHijriah,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.brown,
                  foregroundColor: Colors.white,
                  minimumSize: Size(double.infinity, 50),
                ),
                child: Text("Tentukan Tanggal Hijriah"),
              ),

              SizedBox(height: 15),

              Card(
                color: Colors.brown.shade100,
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Center(
                    child: Text(
                      hasilHijriah,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.brown,
                      ),
                    ),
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
