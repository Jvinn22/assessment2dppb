import 'package:flutter/material.dart';

class DaftarTarifPage extends StatelessWidget {
  final List<Map<String, String>> daftarTarif;

  const DaftarTarifPage({super.key, required this.daftarTarif});

  IconData _ambilIkonKategori(String kategori) {
    switch (kategori) {
      case 'Plastik':
        return Icons.local_drink;
      case 'Kertas':
        return Icons.description;
      case 'Logam':
        return Icons.hardware;
      case 'Kaca':
        return Icons.wine_bar;
      default:
        return Icons.eco;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Tarif Sampah'),
        backgroundColor: const Color(0xFF1B7A43),
        foregroundColor: Colors.white,
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: daftarTarif.length,
        separatorBuilder: (_, __) => const Divider(height: 12),
        itemBuilder: (context, index) {
          final item = daftarTarif[index];
          final String jenis = item['jenis'] ?? '-';
          final String harga = item['harga'] ?? '-';
          final String kategori = item['kategori'] ?? '-';

          return Card(
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: const Color(0xFFE8F5E9),
                child: Icon(
                  _ambilIkonKategori(kategori),
                  color: const Color(0xFF1B7A43),
                ),
              ),
              title: Text(
                jenis,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text('Kategori: $kategori'),
              trailing: Text(
                harga,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1B7A43),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}