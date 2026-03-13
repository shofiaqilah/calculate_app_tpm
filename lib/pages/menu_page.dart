import 'package:calculate_app/pages/bil_page.dart';
import 'package:calculate_app/pages/hitung_char.dart';
import 'package:calculate_app/pages/hitung_luas.dart';
import 'package:calculate_app/pages/login_page.dart';
import 'package:calculate_app/pages/operasi_page.dart';
import 'package:calculate_app/pages/stopwatch_page.dart';
import 'package:calculate_app/pages/tanggal_page.dart';
import 'package:flutter/material.dart';

class MenuPage extends StatefulWidget {
  final String usn;
  const MenuPage({super.key, required this.usn});

  @override
  State<MenuPage> createState() => _MenuPageState();
}

class _MenuPageState extends State<MenuPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Menu Utama'),
        backgroundColor: Colors.brown[700],
        foregroundColor: Colors.white,
        actions: [
          // button untuk logout
          IconButton(
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => LoginPage()),
                (route) => false,
              );
            },
            icon: Icon(Icons.logout),
          ),
        ],
      ),

      // body
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // anggota kelompok
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadiusGeometry.circular(12),
              ),

              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Text(
                      "Anggota Kelompok / IF-E",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    Text("Nabila Putri Salsabila / 123230002"),
                    Text("Mufidah Shofi Aqilah / 123230133"),
                    Text("Sarah Aryandi Nugrahaeni / 123230136"),
                    Text("Kurniasari Salasa / 123230236"),
                  ],
                ),
              ),
            ),

            SizedBox(height: 25),

            // bagian menu
            menuButton(
              icon: Icons.add,
              text: "Operasi + dan -",
              page: OperasiPage(),
            ),
            menuButton(
              icon: Icons.numbers,
              text: "Bilangan Ganjil/Genap dan Prima",
              page: BilPage(),
            ),
            menuButton(
              icon: Icons.text_fields,
              text: "Hitung Karakter",
              page: HitungChar(),
            ),
            menuButton(
              icon: Icons.square_foot,
              text: "Hitung Luas dan Volume",
              page: HitungLuas(),
            ),
            menuButton(
              icon: Icons.timer,
              text: "Stopwatch",
              page: StopwatchPage(),
            ),
            menuButton(
              icon: Icons.calendar_month, 
              text: "Penanggalan", 
              page: TanggalPage())
          ],
        ),
        // child: Center(
        //   child: Column(
        //     children: [
        //       Column(
        //         children: [
        //           Text(
        //             "Anggota Kelompok / IF-E",
        //             style: TextStyle(
        //               fontSize: 16,
        //               fontWeight: FontWeight.bold,
        //             ),
        //           ),
        //           SizedBox(height: 6),

        //           Text("Nabila Putri Salsabila / 123230002"),
        //           Text("Mufidah Shofi Aqilah / 123230133"),
        //           Text("Sarah Aryandi Nugrahaeni / 123230136"),
        //           Text("Kurniasari Salasa / 123230236")

        //         ],
        //       ),

        //       SizedBox(height: 30),

        //       // menu 1
        //       ElevatedButton(
        //         onPressed: () {
        //           Navigator.push(
        //             context,
        //             MaterialPageRoute(builder: (context) => OperasiPage()),
        //           );
        //         },
        //         child: Text("Operasi + dan -"),
        //       ),

        //       // menu 2
        //       ElevatedButton(
        //         onPressed: () {
        //           Navigator.push(
        //             context,
        //             MaterialPageRoute(builder: (context) => BilPage()),
        //           );
        //         },
        //         child: Text("Bilangan Ganjil/Genap dan Prima"),
        //       ),

        //       // menu 3
        //       ElevatedButton(
        //         onPressed: () {
        //           Navigator.push(
        //             context,
        //             MaterialPageRoute(builder: (context) => HitungChar()),
        //           );
        //         },
        //         child: Text("Hitung Karakter Teks Input"),
        //       ),

        //       // menu 4
        //       ElevatedButton(
        //         onPressed: () {
        //           Navigator.push(
        //             context,
        //             MaterialPageRoute(builder: (context) => HitungLuas()),
        //           );
        //         },
        //         child: Text("Hitung Luas dan Volume"),
        //       ),

        //       // menu 5 (stopwatch)
        //       ElevatedButton(
        //         onPressed: () {
        //           Navigator.push(
        //             context,
        //             MaterialPageRoute(builder: (context) => StopwatchPage()),
        //           );
        //         },
        //         child: Text("Stopwatch"),
        //       ),
        //     ],
        //   ),
        // ),
      ),
    );
  }

  Widget menuButton({
    required IconData icon,
    required String text,
    required Widget page,
  }) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton.icon(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => page),
            );
          },
          label: Text(
            text,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          icon: Icon(icon, color: Colors.white),
          style: ButtonStyle(
            backgroundColor: WidgetStateProperty.resolveWith<Color>((states) {
              if (states.contains(WidgetState.pressed)) {
                return Colors.brown;
              }
              return Colors.brown.shade300;
            }),
            padding: WidgetStateProperty.all(
              EdgeInsets.symmetric(vertical: 14),
            ),
            shape: WidgetStateProperty.all(
              RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(10))
            )
          ),
        ),
      ),
    );
  }
}
