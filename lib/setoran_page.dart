import 'package:flutter/material.dart';

class SetoranPage extends StatefulWidget {
  final List<Map<String, String>> daftarSetoran;
  final List<Map<String, String>> daftarTarif;
  final ValueChanged<Map<String, String>> onTambahSetoran;
  final ValueChanged<int> onHapusSetoran;

  const SetoranPage({
    super.key,
    required this.daftarSetoran,
    required this.daftarTarif,
    required this.onTambahSetoran,
    required this.onHapusSetoran,
  });

  @override
  State<SetoranPage> createState() => _SetoranPageState();
}

class _SetoranPageState extends State<SetoranPage> {
  final TextEditingController _wargaController = TextEditingController();
  final TextEditingController _beratController = TextEditingController();
  String? _jenisSampahTerpilih;

  @override
  void dispose() {
    _wargaController.dispose();
    _beratController.dispose();
    super.dispose();
  }

  void _bukaModalPilihJenisSampah() {
    showModalBottomSheet(
      context: context,
      builder: (ctx) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Padding(
                padding: EdgeInsets.all(14),
                child: Text(
                  'Pilih Jenis Sampah',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
              const Divider(height: 1),
              ...widget.daftarTarif.map((tarif) {
                final String jenis = tarif['jenis'] ?? '';
                final String harga = tarif['harga'] ?? '';
                return ListTile(
                  title: Text(jenis),
                  subtitle: Text(harga),
                  onTap: () {
                    setState(() {
                      _jenisSampahTerpilih = jenis;
                    });
                    Navigator.pop(ctx);
                  },
                );
              }),
            ],
          ),
        );
      },
    );
  }

  void _simpanSetoran() {
    final String warga = _wargaController.text.trim().isEmpty
        ? 'Warga Umum'
        : _wargaController.text.trim();
    final String jenis =
        (_jenisSampahTerpilih == null || _jenisSampahTerpilih!.isEmpty)
            ? 'Botol Plastik PET'
            : _jenisSampahTerpilih!;
    final String beratKg = _beratController.text.trim().isEmpty
        ? '1.0'
        : _beratController.text.trim();

    widget.onTambahSetoran({
      'warga': warga,
      'jenis': jenis,
      'beratKg': beratKg,
    });

    _wargaController.clear();
    _beratController.clear();
    setState(() {
      _jenisSampahTerpilih = null;
    });
  }

  Future<void> _konfirmasiHapusSetoran(int index) async {
    final String namaWarga = widget.daftarSetoran[index]['warga'] ?? 'data ini';

    final bool? konfirmasi = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (ctx) {
        return AlertDialog(
          title: const Text('Konfirmasi Hapus'),
          content: Text('Hapus data setoran milik "$namaWarga"?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Batal'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(ctx, true),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              child: const Text('Hapus'),
            ),
          ],
        );
      },
    );

    if (konfirmasi == true) {
      widget.onHapusSetoran(index);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Setoran Sampah'),
        backgroundColor: const Color(0xFF1B7A43),
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextField(
                  controller: _wargaController,
                  decoration: const InputDecoration(
                    labelText: 'Nama Warga',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _beratController,
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                  decoration: const InputDecoration(
                    labelText: 'Berat (kg)',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                OutlinedButton(
                  onPressed: _bukaModalPilihJenisSampah,
                  child: Text(
                    _jenisSampahTerpilih == null
                        ? 'Pilih Jenis Sampah'
                        : 'Jenis Sampah: $_jenisSampahTerpilih',
                  ),
                ),
                const SizedBox(height: 10),
                ElevatedButton(
                  onPressed: _simpanSetoran,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1B7A43),
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('Simpan Setoran'),
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: widget.daftarSetoran.length,
              separatorBuilder: (_, __) => const Divider(height: 10),
              itemBuilder: (context, index) {
                final item = widget.daftarSetoran[index];
                final String warga = item['warga'] ?? '-';
                final String jenis = item['jenis'] ?? '-';
                final String berat = item['beratKg'] ?? '0';

                return Card(
                  child: ListTile(
                    title: Text(
                      warga,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text('$jenis • $berat kg'),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () => _konfirmasiHapusSetoran(index),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}