import 'package:flutter/material.dart';
import 'bank_sampah_data.dart';
import 'login_petugas_page.dart';

void main() {
  runApp(const BandungEcoBankApp());
}

class BandungEcoBankApp extends StatelessWidget {
  const BandungEcoBankApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: kNamaAplikasi,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF1B7A43),
      ),
      home: const LoginPetugasPage(),
    );
  }
}