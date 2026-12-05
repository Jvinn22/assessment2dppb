import 'package:flutter/material.dart';
import 'bank_sampah_data.dart';
import 'beranda_page.dart';
import 'daftar_tarif_page.dart';
import 'setoran_page.dart';

class DashboardPage extends StatefulWidget {
  final String namaPetugas;

  const DashboardPage({super.key, required this.namaPetugas});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _indexMenu = 0;
  bool _isUnitBuka = true;

  final List<Map<String, String>> daftarSetoran =
      List<Map<String, String>>.from(
    daftarSetoranAwal.map((item) => Map<String, String>.from(item)),
  );

  void _tambahSetoran(Map<String, String> setoranBaru) {
    setState(() {
      daftarSetoran.insert(0, setoranBaru);
    });
  }

  void _hapusSetoran(int index) {
    setState(() {
      daftarSetoran.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> halaman = [
      BerandaPage(
        namaPetugas: widget.namaPetugas,
        isUnitBuka: _isUnitBuka,
        onUbahStatusUnit: (nilai) => setState(() => _isUnitBuka = nilai),
        jumlahKategori: daftarTarif.length,
        totalTransaksi: daftarSetoran.length,
      ),
      DaftarTarifPage(daftarTarif: daftarTarif),
      SetoranPage(
        daftarSetoran: daftarSetoran,
        daftarTarif: daftarTarif,
        onTambahSetoran: _tambahSetoran,
        onHapusSetoran: _hapusSetoran,
      ),
    ];

    return Scaffold(
      body: halaman[_indexMenu],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _indexMenu,
        onTap: (index) => setState(() => _indexMenu = index),
        selectedItemColor: const Color(0xFF1B7A43),
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Beranda',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.list_alt),
            label: 'Tarif',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.assignment),
            label: 'Setoran',
          ),
        ],
      ),
    );
  }
}