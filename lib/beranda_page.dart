import 'package:flutter/material.dart';
import 'bank_sampah_data.dart';

class BerandaPage extends StatelessWidget {
  final String namaPetugas;
  final bool isUnitBuka;
  final ValueChanged<bool> onUbahStatusUnit;
  final int jumlahKategori;
  final int totalTransaksi;

  const BerandaPage({
    super.key,
    required this.namaPetugas,
    required this.isUnitBuka,
    required this.onUbahStatusUnit,
    required this.jumlahKategori,
    required this.totalTransaksi,
  });

  @override
  Widget build(BuildContext context) {
    final String teksStatus = isUnitBuka ? 'Unit Buka' : 'Unit Tutup';
    final Color warnaBadge =
        isUnitBuka ? const Color(0xFF2ECC71) : const Color(0xFFE74C3C);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF1B7A43),
        foregroundColor: Colors.white,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              kNamaAplikasi,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Text(
              'Halo, $namaPetugas',
              style: const TextStyle(fontSize: 12, color: Colors.white70),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Stack(
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.fromLTRB(20, 26, 20, 22),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF145A32), Color(0xFF27AE60)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF145A32).withOpacity(0.25),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 14),
                      Text(
                        'Bank Sampah Kota Bandung',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 6),
                      Text(
                        'Pencatatan setoran sampah terpilah berbasis digital untuk kelurahan.',
                        style: TextStyle(color: Colors.white70, fontSize: 13),
                      ),
                    ],
                  ),
                ),
                Positioned(
                  top: 12,
                  right: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: warnaBadge,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      teksStatus,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            const Text(
              'Layanan ini memudahkan petugas bank sampah mencatat transaksi setoran warga secara tertib dan cepat. '
              'Petugas dapat mengecek tarif sampah terpilah serta menambah atau menghapus data setoran warga. '
              'Gunakan tombol switch di bawah untuk memperbarui status operasional loket.',
              style: TextStyle(fontSize: 13.5, height: 1.45),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(
                            Icons.category,
                            color: Color(0xFF1B7A43),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            '$jumlahKategori Kategori',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const Text(
                            'Kategori Sampah',
                            style: TextStyle(fontSize: 12, color: Colors.black54),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(
                            Icons.receipt_long,
                            color: Color(0xFF1B7A43),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            '$totalTransaksi Transaksi',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const Text(
                            'Total Setoran',
                            style: TextStyle(fontSize: 12, color: Colors.black54),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 26,
                      backgroundColor: const Color(0xFF1B7A43),
                      child: Text(
                        namaPetugas.isNotEmpty
                            ? namaPetugas[0].toUpperCase()
                            : 'P',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            namaPetugas,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const Text(
                            'ID Petugas: $kNimPetugas',
                            style: TextStyle(fontSize: 12.5),
                          ),
                          const Text(
                            kUnitBankSampah,
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.black54,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            Card(
              child: SwitchListTile(
                value: isUnitBuka,
                onChanged: onUbahStatusUnit,
                activeColor: const Color(0xFF1B7A43),
                title: const Text(
                  'Status Loket',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                subtitle: Text(teksStatus),
              ),
            ),
          ],
        ),
      ),
    );
  }
}