import 'package:flutter/material.dart';
import 'detail_pesanan_page.dart';

class BerandaPage extends StatelessWidget {
  const BerandaPage({Key? key}) : super(key: key);

  void _bukaDetail(BuildContext context, String layanan) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetailPesananPage(layanan: layanan),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F9FF),
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        elevation: 0,
        title: const Text(
          'LaundryKu',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Banner promo
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.lightBlue[100],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Image.asset(
                    'assets/images/gantungan_baju1.png',
                    width: 70,
                    height: 70,
                    fit: BoxFit.cover,
                  ),
                  const SizedBox(width: 10),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Diskon 30%",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.blueAccent,
                          ),
                        ),
                        Text(
                          "untuk layanan laundry minggu ini!",
                          style: TextStyle(fontSize: 13, color: Colors.black54),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              "Layanan Kami",
              style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 12),

            // Grid layanan (ukuran diperkecil)
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.4, // supaya tampilan lebih kecil dan padat
              children: [
                _buildLayananCard(
                  context,
                  icon: Icons.local_laundry_service,
                  title: 'Cuci Kiloan',
                  harga: 'Rp7.000 / kg',
                  color: Colors.blueAccent,
                ),
                _buildLayananCard(
                  context,
                  icon: Icons.iron,
                  title: 'Setrika Saja',
                  harga: 'Rp5.000 / kg',
                  color: Colors.orangeAccent,
                ),
                _buildLayananCard(
                  context,
                  icon: Icons.local_shipping,
                  title: 'Antar Jemput',
                  harga: 'Rp10.000 / trip',
                  color: Colors.green,
                ),
                _buildLayananCard(
                  context,
                  icon: Icons.cleaning_services,
                  title: 'Cuci Express',
                  harga: 'Rp12.000 / kg',
                  color: Colors.purple,
                ),
              ],
            ),

            const SizedBox(height: 24),

            const Text(
              "Status Pesanan Terbaru",
              style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 8),

            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 5,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('INV-20251026',
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      SizedBox(height: 4),
                      Text('Status: Sedang Dicuci',
                          style: TextStyle(color: Colors.blueGrey)),
                    ],
                  ),
                  Icon(Icons.chevron_right, color: Colors.blueAccent)
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget kartu layanan (ukuran disesuaikan)
  Widget _buildLayananCard(BuildContext context,
      {required IconData icon,
      required String title,
      required String harga,
      required Color color}) {
    return GestureDetector(
      onTap: () => _bukaDetail(context, title),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 24,
              backgroundColor: color.withOpacity(0.2),
              child: Icon(icon, color: color, size: 26),
            ),
            const SizedBox(height: 8),
            Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 4),
            Text(
              harga,
              style: const TextStyle(
                fontSize: 12,
                color: Colors.blueGrey,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
