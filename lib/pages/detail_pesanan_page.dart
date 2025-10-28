import 'package:flutter/material.dart';

class DetailPesananPage extends StatefulWidget {
  final String layanan;

  const DetailPesananPage({Key? key, required this.layanan}) : super(key: key);

  @override
  State<DetailPesananPage> createState() => _DetailPesananPageState();
}

class _DetailPesananPageState extends State<DetailPesananPage> {
  final TextEditingController _keteranganController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Pesanan'),
        backgroundColor: Colors.blueAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Nama layanan yang dipilih
            Text(
              'Layanan: ${widget.layanan}',
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            // Keterangan tambahan
            const Text(
              "Keterangan tambahan (opsional):",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 8),

            TextField(
              controller: _keteranganController,
              decoration: InputDecoration(
                hintText: "Contoh: Tolong disetrika rapi, atau ambil jam 5 sore",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              maxLines: 3,
            ),

            const SizedBox(height: 30),

            // Tombol Simpan Pesanan
            Center(
              child: ElevatedButton.icon(
                onPressed: () {
                  // Simpan data dan kirim ke halaman Pesanan
                  Navigator.pushNamed(
                    context,
                    '/pesanan',
                    arguments: {
                      'layanan': widget.layanan,
                      'keterangan': _keteranganController.text,
                    },
                  );
                },
                icon: const Icon(Icons.save),
                label: const Text(
                  'Simpan Pesanan',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 40, vertical: 14),
                  backgroundColor: Colors.blueAccent,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}