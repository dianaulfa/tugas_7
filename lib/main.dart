import 'package:flutter/material.dart';
import 'pages/splash_screen.dart';
import 'pages/beranda_page.dart';
import 'pages/pesanan_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // menghilangkan tulisan debug
      title: 'LaundryKu',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const SplashScreen(), // halaman pertama yang dibuka

      // ➤ Daftarkan route agar bisa navigasi antar halaman
      routes: {
        '/beranda': (context) => const BerandaPage(),
        '/pesanan': (context) => const PesananPage(layananDipilih: 'Cuci Kiloan'),
      },
    );
  }
}