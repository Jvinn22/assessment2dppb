import 'package:flutter/material.dart';
import 'bank_sampah_data.dart';
import 'dashboard_page.dart';

class LoginPetugasPage extends StatefulWidget {
  const LoginPetugasPage({super.key});

  @override
  State<LoginPetugasPage> createState() => _LoginPetugasPageState();
}

class _LoginPetugasPageState extends State<LoginPetugasPage> {
  final TextEditingController _namaPetugasController = TextEditingController();

  @override
  void dispose() {
    _namaPetugasController.dispose();
    super.dispose();
  }

  void _masukDashboard() {
    final String inputNama = _namaPetugasController.text.trim();
    final String namaPetugas =
        inputNama.isEmpty ? kNamaPetugasDefault : inputNama;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => DashboardPage(namaPetugas: namaPetugas),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Masuk Petugas'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Nama Petugas',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _namaPetugasController,
                textInputAction: TextInputAction.done,
                onSubmitted: (_) => _masukDashboard(),
                decoration: InputDecoration(
                  hintText: 'Masukkan nama petugas (default: $kNamaPetugasDefault)',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _masukDashboard,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1B7A43),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text('Masuk Dashboard'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}