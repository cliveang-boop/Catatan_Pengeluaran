import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:catatan_pengeluaran/providers/kategori_provider.dart';
import 'package:catatan_pengeluaran/providers/pengeluaran_provider.dart';

class TambahScreen extends ConsumerStatefulWidget {
  const TambahScreen({super.key});

  @override
  ConsumerState<TambahScreen> createState() => _TambahScreenState();
}

class _TambahScreenState extends ConsumerState<TambahScreen> {
  final _namaController = TextEditingController();
  final _jumlahController = TextEditingController();
  Kategori _selectedKategori = Kategori.makanan;

  @override
  void dispose() {
    _namaController.dispose();
    _jumlahController.dispose();
    super.dispose();
  }

  void _simpan() {
    final nama = _namaController.text.trim();
    final jumlah = int.tryParse(_jumlahController.text) ?? 0;

    if (nama.isEmpty || jumlah <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Isi nama dan jumlah dengan benar.')),
      );
      return;
    }

    final daftarLama = ref.read(pengeluaranProvider);

    // Buat list baru berisi data lama ditambah data baru.
    ref.read(pengeluaranProvider.notifier).state = [
      ...daftarLama,
      Pengeluaran(nama: nama, jumlah: jumlah, kategori: _selectedKategori),
    ];

    _namaController.clear();
    _jumlahController.clear();
    FocusScope.of(context).unfocus();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Pengeluaran tersimpan.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(
            controller: _namaController,
            decoration: const InputDecoration(labelText: 'Nama pengeluaran'),
          ),
          TextField(
            controller: _jumlahController,
            decoration: const InputDecoration(labelText: 'Jumlah (Rp)'),
            keyboardType: TextInputType.number,
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
              LengthLimitingTextInputFormatter(12),
            ],
          ),
          const SizedBox(height: 16),
          const Text('Pilih kategori:'),
          RadioGroup<Kategori>(
            groupValue: _selectedKategori,
            onChanged: (value) {
              setState(() {
                _selectedKategori = value!;
              });
            },
            child: const Column(
              children: [
                ListTile(
                  title: Text('Makanan'),
                  leading: Radio<Kategori>(value: Kategori.makanan),
                ),
                ListTile(
                  title: Text('Transportasi'),
                  leading: Radio<Kategori>(value: Kategori.transportasi),
                ),
                ListTile(
                  title: Text('Belanja'),
                  leading: Radio<Kategori>(value: Kategori.belanja),
                ),
                ListTile(
                  title: Text('Lainnya'),
                  leading: Radio<Kategori>(value: Kategori.lainnya),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton(onPressed: _simpan, child: const Text('Simpan')),
        ],
      ),
    );
  }
}
