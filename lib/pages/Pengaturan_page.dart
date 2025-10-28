import 'package:flutter/material.dart';

class SettingPage extends StatelessWidget {
  const SettingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pengaturan'),
        backgroundColor: Colors.blueAccent,
        centerTitle: true,
      ),
      body: ListView(
        children: [
          const SizedBox(height: 10),
          _buildSectionTitle("Pengaturan Layanan"),
          _buildTile(Icons.local_laundry_service, "Layanan Favorit",
              "Atur jenis layanan yang sering digunakan"),
          _buildTile(Icons.access_time, "Waktu Antar/Jemput",
              "Pilih waktu yang diinginkan"),
          _buildSectionTitle("Tampilan"),
          _buildTile(Icons.dark_mode, "Mode Gelap", "Ubah tampilan aplikasi"),
          _buildSectionTitle("Informasi"),
          _buildTile(Icons.phone, "Hubungi Kami", "Lihat informasi kontak laundry"),
          _buildTile(Icons.info, "Tentang Aplikasi", "Versi dan pembuat aplikasi"),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Text(
        title,
        style: const TextStyle(
            fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87),
      ),
    );
  }

  Widget _buildTile(IconData icon, String title, String subtitle) {
    return ListTile(
      leading: Icon(icon, color: Colors.blueAccent),
      title: Text(title),
      subtitle: Text(subtitle),
      trailing: const Icon(Icons.chevron_right),
      onTap: () {},
    );
  }
}
