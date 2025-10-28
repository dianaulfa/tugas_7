import 'package:flutter/material.dart';

class PesananPage extends StatelessWidget {
  final String layananDipilih;

  const PesananPage({super.key, required this.layananDipilih});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detail Pesanan')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Text('Layanan Dipilih: $layananDipilih'),
      ),
    );
  }
}