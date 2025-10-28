import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Row and Column',
      home: Scaffold(
        appBar: AppBar(
          title: Text('Row and Column'),
        ),
        body: Center(
          child: Column(
            // Column utama untuk menampung 2 baris (Row)
            mainAxisAlignment: MainAxisAlignment.center, // Menengahkan 2 baris secara vertikal
            children: [
              // BARIS PERTAMA
              Row(
                mainAxisAlignment: MainAxisAlignment.center, // Menengahkan 2 kotak secara horizontal
                children: [
                  // Mengirim data warna kotak dan teks yang berbeda
                  KotakBiruJempol(
                      warnaKotak: Colors.blue[800]!,
                      teks: "Biru"
                  ),
                  SizedBox(width: 20), // Jarak horizontal
                  KotakBiruJempol(
                      warnaKotak: Colors.pink[400]!,
                      teks: "Pink"
                  ),
                ],
              ),
              SizedBox(height: 20), // Jarak vertikal antar baris

              // BARIS KEDUA
              Row(
                mainAxisAlignment: MainAxisAlignment.center, // Menengahkan 2 kotak secara horizontal
                children: [
                  KotakBiruJempol(
                      warnaKotak: Colors.purple[600]!,
                      teks:"ungu"
                  ),
                  SizedBox(width: 20), // Jarak horizontal
                  KotakBiruJempol(
                      warnaKotak: Colors.green[700]!,
                      teks: "Hijau"
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class KotakBiruJempol extends StatelessWidget {
  // 1. Tambahkan variabel untuk menampung data
  final Color warnaKotak;
  final String teks;

  // 2. Buat constructor untuk menerima data tersebut
  // Constructor ini mewajibkan 'warnaKotak' dan 'teks' untuk diisi
  const KotakBiruJempol({
    Key? key,
    required this.warnaKotak, // Wajib diisi
    required this.teks,       // Wajib diisi
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100,
      height: 100,
      decoration: BoxDecoration(
        // 3. Gunakan 'warnaKotak' dari parameter
        color: warnaKotak,
        border: Border.all(color: Colors.black, width: 2),
        borderRadius: BorderRadius.circular(12),
      ),
      // 4. Ganti child menjadi Column sesuai permintaanmu
      child: Column(
        // Menengahkan isi Column (Icon + Teks) secara vertikal
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Icon tetap seperti kode aslimu
          Icon(
            Icons.favorite,
            color: Colors.red,
            size: 40,
          ),
          // Beri jarak antara icon dan teks
          SizedBox(height: 8),
          // 5. Tambahkan Text di bawah icon
          Text(
            teks, // Gunakan 'teks' dari parameter
            style: TextStyle(
              color: Colors.white, // Beri warna agar kontras
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}