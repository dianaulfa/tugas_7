import 'package:flutter/material.dart';
import 'Home_page.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const HomePage()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Color.fromARGB(255, 145, 213, 245),
      body: Center(
        child: Image(
          image: AssetImage('assets/images/gantungan_baju1.png'),
          width: 200, // bisa diubah sesuai kebutuhan
        ),
      ),
    );
  }
}
